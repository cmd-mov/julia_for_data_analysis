import CSV
using DataFrames
using Plots

puzzles = CSV.read("puzzles.csv", DataFrame);

using Statistics

plays_lo = median(puzzles.NbPlays)
puzzles.NbPlays .> plays_lo

rating_lo = 1500
rating_hi = quantile(puzzles.Rating, 0.99)
rating_lo .< puzzles.Rating .< rating_hi

row_selector = (puzzles.NbPlays .> plays_lo) .&&
    (rating_lo .< puzzles.Rating .< rating_hi)

good = puzzles[row_selector, ["Rating", "Popularity"]]

plot(histogram(good.Rating; label="Rating"),
     histogram(good.Popularity; label="Popularity"))

using StatsBase
summarystats(puzzles.NbPlays[puzzles.Popularity .== 100])
summarystats(puzzles.NbPlays[puzzles.Popularity .== -100])

puzzles[1, "Rating"]
puzzles[:, "Rating"]
row1 = puzzles[1, ["Popularity", "Rating"]]

row1.Rating
row1["Rating"]
row1[:Rating]
row1."Rating"

puzzles[1, r"Rating"]
puzzles[1, Between("Rating", "Popularity")]

using BenchmarkTools
@btime $puzzles[:, ["Rating", "Popularity"]];
@btime $puzzles[!, ["Rating", "Popularity"]];

@view puzzles[1, 1]
@view puzzles[[1], 1]
@view puzzles[1, [1]]
@view puzzles[[1], [1]]

@btime $puzzles[$row_selector, ["Rating", "Popularity"]];
@btime @view $puzzles[$row_selector, ["Rating", "Popularity"]];
parentindices(@view puzzles[row_selector, ["Rating", "Popularity"]])

describe(good)

rating_mapping = Dict{Int, Vector{Int}}()

for (i, rating) in enumerate(good.Rating)
    if haskey(rating_mapping, rating)
        push!(rating_mapping[rating], i)
    else
        rating_mapping[rating] = [i]
    end
end

good[rating_mapping[2108], :]

nrow(good) == sum(map(length, values(rating_mapping)))

mean(good[rating_mapping[2108], "Popularity"])
ratings = unique(good.Rating)

mean_popularities = map(ratings) do rating
    indices = rating_mapping[rating]
    popularities = good[indices, "Popularity"]
    return mean(popularities)
end

[mean(good[rating_mapping[rating], "Popularity"]) for rating in ratings]

scatter(ratings, mean_popularities;
        xlabel="rating", ylabel="mean popularity", legend=false)

using Loess
model = loess(ratings, mean_popularities);
ratings_predict = float(sort(ratings))
popularity_predict = predict(model, ratings_predict)

plot!(ratings_predict, popularity_predict; width=5, color="black")

model2 = loess(ratings, mean_popularities, span = 0.25);
popularity_predict2 = predict(model2, ratings_predict)

plot!(ratings_predict, popularity_predict2; width=5, color="black")

combine(groupby(good, :Rating), :Popularity => mean)
