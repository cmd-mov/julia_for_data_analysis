function print_supertypes(T)
    println(T)
    T == Any || print_supertypes(supertype(T))
    return nothing
end

function print_subtypes(T, indent_level=0)
    println(" " ^ indent_level, T)
    for S in subtypes(T)
        print_subtypes(S, indent_level + 2)
    end
    return nothing
end

printsubtypes(Integer)
print_supertypes(typeof([1,2,3]))

typejoin(typeof([1.0, 2.0, 3.0]), typeof(1:3))

fun(x) = println("unsupported type")
fun(x::Number) = println("a number was passed")
fun(x::Float64) = println("a Float64 value")
methods(fun)

fun("hello")
fun(1)
fun(2.0)

bar(x, y) = "no numbers passed"
bar(x::Number, y) = "first argument is a number"
bar(x, y::Number) = "second argument is a number"
bar(x::Number, y::Number) = "both arguments are numbers"

bar("word", "word2")
bar(1, "word2")
bar("word", 2)
bar(1,2)

function winsorized_mean(x::AbstractVector, k::Integer)
    k >= 0 || throw(ArgumentError("k must be non-negative"))
    length(x) > 2 * k || throw(ArgumentError("k is too large"))
    y = sort!(collect(x))
    for i in 1:k
        y[i] = y[k + 1]
        y[end - i + 1] = y[end - k]
    end
    return sum(y) / length(y)
end

winsorized_mean([8, 3, 1, 5, 7], 1)
winsorized_mean(1:10, 2)
# winsorized_mean(1:10, "a")
# winsorized_mean(1:10, -1)

# include("chapter2.jl")

module ExampleModule
function example()
    println("Hello")
end
end # ExampleModule

import Statistics

Statistics.mean([8, 3, 1, 5, 7])

using Statistics
mean([8, 3, 1, 5, 7])

using StatsBase
mean(winsor([8, 3, 1, 5, 7], count=1))

@time 1 + 2
@time(1 + 2)

@assert 1 == 2 "1 is not equal 2"

@macroexpand @assert(1 == 2, "1 is not equal 2")

using BenchmarkTools
x = rand(10^6);
@benchmark winsorized_mean($x, 10^5)
@benchmark mean(winsor($x; count=10^5))
@btime mean(winsor($x; count=10^5))

@edit winsor(x, count=10^5)
