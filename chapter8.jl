import Downloads

if isfile("new_puzzles.csv.bz2")
    @info "file already present"
else
    @info "fetching file"
    # Downloads.download("https://database.lichess.org/" *
    #     "lichess_db_puzzle.csv.bz2",
    #                    "new_puzzles.csv.bz2")
    Downloads.download("https://github.com/bkamins/JuliaForDataAnalysis/blob/main/" * "puzzles.csv.bz2", "puzzles.csv.bz2")
end

using CodecBzip2

compressed = read("puzzles.csv.bz2")
plain = transcode(Bzip2Decompressor, compressed)

length(plain) / length(compressed)

open("puzzles.csv", "w") do io
    println(io, "PuzzleId,FEN,Moves,Rating,RatingDeviation," *
        "Popularity,NbPlays,Themes,GameUrl")
    write(io, plain)
end

import CSV
using DataFrames

puzzles = CSV.read("puzzles.csv", DataFrame);

puzzles2 = CSV.read(plain, DataFrame;
                    header=["PuzzleId", "FEN", "Moves",
                            "Rating", "RatingDeviation",
                            "Popularity", "NbPlays",
                            "Themes", "GameUrl"]);

puzzles = puzzles2 # returns true
compressed = nothing
pain = nothing

show(describe(puzzles); truncate=14)
ncol(puzzles)
nrow(puzzles)
names(puzzles)
# CSV.write("puzzles2.csv", puzzles)

puzzles.Rating

using BenchmarkTools
@btime $puzzles.Rating;
@btime $puzzles."Rating"
puzzles[:, "Rating"]
puzzles[:, :Rating]
puzzles[:, 4]
col = "Rating"
puzzles[:, col]
columnindex(puzzles, "Rating")
columnindex(puzzles, "Some fancy column name")
hasproperty(puzzles, "Rating")
hasproperty(puzzles, "Some fancy column name")

@btime $puzzles[:, :Rating];
@btime $puzzles[!, "Rating"]
@btime $puzzles[!, :Rating]
@btime $puzzles[!, 4]
@btime $puzzles[!, $col]

using Plots
plot(histogram(puzzles.Rating; label="Rating"),
     histogram(puzzles.RatingDeviation; label="RatingDeviation"),
     histogram(puzzles.Popularity; label="Popularity"),
     histogram(puzzles.NbPlays; label="NbPlays"))


plot([histogram(puzzles[!, col]; label=col) for
          col in ["Rating", "RatingDeviation",
                  "Popularity", "NbPlays"]]...)

using Arrow
Arrow.write("puzzles.arrow", puzzles)
arrow_table = Arrow.Table("puzzles.arrow")
puzzles_arrow = DataFrame(arrow_table)
puzzles_arrow == puzzles

using SQLite
db = SQLite.DB("puzzles.db")
SQLite.load!(puzzles, db, "puzzles")
SQLite.tables(db)
SQLite.columns(db, "puzzles")
query = DBInterface.execute(db, "SELECT * FROM puzzles")
puzzles_db = DataFrame(query);
puzzles_db == puzzles
puzzles_db.PuzzleId
close(db)
