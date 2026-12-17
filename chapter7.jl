using HTTP
using JSON3

query = "https://api.nbp.pl/api/exchangerates/rates/a/usd/" *
    "2020-06-01/?format=json"
response = HTTP.get(query)
response.body
String(copy(response.body))

json = JSON3.read(response.body)
json.table
json.currency
json.code
json.rates

json.rates[1].mid
only(json.rates).mid
only([])
only([1,2])

query2 = "https://api.nbp.pl/api/exchangerates/rates/a/usd/" *
    "2020-06-06/?format=json"
response2 = HTTP.get(query2)

try
    response2 = HTTP.get(query2)
    json2 = JSON3.read(response2.body)
    only(json2.rates).mid
catch e
    if e isa HTTP.ExceptionRequest.StatusError
        missing
    else
        rethrow(e)
    end
end
missing

ismissing(missing)
ismissing(1)
coalesce(missing, true)
coalesce(missing, false)
x = [1, missing, 3, 4, missing]
coalesce.(x,0)
y = skipmissing(x)
sum(y)

fun(x :: Int, y :: Int) = x + y
using Missings
fun2 = passmissing(fun)
fun2(1, 2)
fun2(1, missing)
v = ["1", "2", missing, "4"]
passmissing(parse).(Int, v)

using Dates
d = Date("2020-06-01")
typeof(d)
year(d)
month(d)
day(d)

dates = Date.(2020, 6, 1:30)

Day(1)
d + Day(1)
collect(Date(2020, 5, 20):Day(1):Date(2020, 7, 5))

Date.(2020, 1:12, 1)

function get_rate(date::Date)
    query = "https://api.nbp.pl/api/exchangerates/rates/" *
        "a/usd/$date/?format=json"
    try
        response = HTTP.get(query)
        json = JSON3.read(response.body)
        return only(json.rates).mid
    catch e
        if e isa HTTP.ExceptionRequest.StatusError
            return missing
        else
            rethrow(e)
        end
    end
end

rates = get_rate.(dates)

using Statistics

using Impute


