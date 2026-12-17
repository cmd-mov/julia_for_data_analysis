import Downloads

Downloads.download("https://raw.githubusercontent.com/" *
    "sidooms/MovieTweetings/" *
    "44c525d0c766944910686c60697203cda39305d6/" *
    "snapshots/10K/movies.dat",
                   "movies.dat")

x = 10
"I have $x apples"
"I have $(2 * x) apples"

"a\
b\
c"

"a\n
b\n
c"

raw"C:\my_folder\my_file.txt"
print(raw"C:\my_folder\my_file.txt")

"""
This is some super cool string stuff
Let me add \n and \\ and see how all of
this works. I wonder if $x works
"""

movies = readlines("movies.dat")
movie1 = first(movies)
movie1_parts = split(movie1, "::")

supertype(String)
supertype(SubString)

movie1_parts[2]
rx = r"(.+) \((\d{4})\)$"
m = match(rx, movie1_parts[2])
parse(Int, m[2])

function parseline(line::AbstractString)
    parts = split(line, "::")
    m = match(r"(.+) \((\d{4})\)", parts[2])
    return (id=parts[1],
            name=m[1],
            year=parse(Int, m[2]),
            genres=split(parts[3], "|"))
end

record1 = parseline(movie1)
codeunits("ô")
codeunits("Fantômas")

isascii("Hello world!")
isascii("∀ x: x?0")

records = parseline.(movies)
genres = String[]
for record in records
    append!(genres, record.genres)
end

using FreqTables
table = freqtable(genres)
sort!(table)
names(table)

years = [record.year for record in records]
has_drama = ["Drama" in record.genres for record in records]
drama_prop = proptable(years, has_drama; margins=1)

using Plots
plot(names(drama_prop, 1), drama_prop[:, 2]; legend=false,
     xlabel="year", ylabel="Drama probability")

movies_count = freqtable(years)
plot(names(movies_count, 1), movies_count[:, 1]; legend=false,
     xlabel="year", ylabel="Number of movies")

s1 = Symbol("x")
s2 = Symbol("hello world!")
s3 = Symbol("x", 1)
:x2

:x == :x
:x == :y

using BenchmarkTools
str = string.("x", 1:10^6)
symb = Symbol.(str)

@btime "x" in $str;
@btime :x in $symb;

using InlineStrings
s1 = InlineString("x")
typeof(s1)
s2 = InlineString("∀")
typeof(s2)
sv = inlinestrings(["The", "quick", "brown", "fox", "jumps",
                    "over", "the", "lazy", "dog"])

using Random
Random.seed!(1234)
s1 = [randstring(3) for i in 1:10^6]
s2 = inlinestrings(s1)
Base.summarysize(s1)
Base.summarysize(s2)
@btime sort($s1);
@btime sort($s2);
s3 = Symbol.(s1)
@btime sort($s3);

@btime unique($s1)
@btime unique($s2)
@btime unique($s3)

open("iris.txt", "w") do io
    for i in 1:10^6
        println(io, "Iris setosa")
        println(io, "Iris virginica")
        println(io, "Iris versicolor")
    end
end
isfile("iris.txt")
uncompressed = readlines("iris.txt")

using PooledArrays
compressed = PooledArray(uncompressed)
Base.summarysize(uncompressed)
Base.summarysize(compressed)
compressed.invpool
compressed.pool

compressed[10]
compressed.pool[compressed.refs[10]]

v1 = string.("x", 1:10^6)
v2 = PooledArray(v1)
Base.summarysize(v1)
Base.summarysize(v2)
