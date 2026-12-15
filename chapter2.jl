## Basic syntax
x = 1
y = [1,2,3]
z = copy(y)
z[2] = 10

Kamiński = 1
x₁ = -3
ε = 0.0001

if x₁ > 0
    println("positive")
elseif x₁ < 0
    println("negative")
elseif x₁ == 0
    println("zero")
else
    println("unexpected condition")
end

NaN != NaN

0.1 + 0.2 == 0.3

isapprox(0.1 + 0.2, 0.3)

0.1 + 0.2 ≈ 0.3

x = -7

x < 0 || log(x) > 10

p = 3
0 < p < 10

x < 0 && println(x^2)
iseven(x) || println("x is odd")

x > 0 ? sqrt(x) : sqrt(-x)

a = 9.0
b= a > 0 ? sqrt(a) : sqrt(-a)

for i in [1, 2, 3]
    println(i, " is ", isodd(i) ? "odd" : "even")
end

j = 1
while j < 4
    println(j, " is ", isodd(j) ? "odd" : "even")
    global j += 1
end

x < 0 && begin
    println(x)
    x += 1
    println(x)
    2 * x
end

x > 0 ? (println(x); x) : (x += 1; println(x); x)

## First steps towards a windsorized mean
x = [8, 3, 1, 5, 7]
k = 1
y = sort(x)

for i in 1:k
    y[i] = y[k + 1]
    y[end - i + 1] = y[end - k]
end

s = 0
for v in y
    global s += v
end

s / length(y)

## Functions
function compose(x, y=10; a, b=10)
    return x, y, a, b
end

time_two(x) = 2 * x
map(time_two, [1,2,3])
map(x -> 2 * x, [3,4,5])
sum(x -> x ^ 2, [1,2,3])

sum([1, 2, 3]) do x
    println("processing ", x)
    return x ^ 2
end

h = [4, 7, -23]
sort(h)
h
sort!(h)
h

function winsorized_mean(x, k)
    y = sort(x)
    for i in 1:k
        y[i] = y[k + 1]
        y[end - i + 1] = y[end - k]
    end
    s = 0
    for v in y
        s += v
    end
    return s / length(y)
end

winsorized_mean([8, 3, 1, 5, 7], 1)
