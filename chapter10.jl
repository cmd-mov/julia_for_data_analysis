using DataFrames

aq = [ 10.0 8.04 10.0 9.14 10.0 7.46 8.0 6.58
       8.0 6.95 8.0 8.14 8.0 6.77 8.0 5.76
       13.0 7.58 13.0 8.74 13.0 12.74 8.0 7.71
       9.0 8.81 9.0 8.77 9.0 7.11 8.0 8.84
       11.0 8.33 11.0 9.26 11.0 7.81 8.0 8.47
       14.0 9.96 14.0 8.1 14.0 8.84 8.0 7.04
       6.0 7.24 6.0 6.13 6.0 6.08 8.0 5.25
       4.0 4.26 4.0 3.1 4.0 5.39 19.0 12.50
       12.0 10.84 12.0 9.13 12.0 8.15 8.0 7.91
       7.0 4.82 7.0 7.26 7.0 6.42 8.0 7.91
       5.0 5.68 5.0 4.74 5.0 5.73 8.0 6.89 ]

aq1 = DataFrame(aq, ["x1", "y1", "x2", "y2", "x3", "y3", "x4", "y4"])
DataFrame(aq, [:x1, :y1, :x2, :y2, :x3, :y3, :x4, :y4])
DataFrame(aq, :auto)
aq_vec = collect(eachcol(aq))
DataFrame(aq_vec, ["x1", "y1", "x2", "y2", "x3", "y3", "x4", "y4"])
DataFrame(aq_vec, :auto)

data = (set1=(x=aq[:, 1], y=aq[:, 2]),
        set2=(x=aq[:, 3], y=aq[:, 4]),
        set3=(x=aq[:, 5], y=aq[:, 6]),
        set4=(x=aq[:, 7], y=aq[:, 8]));
DataFrame(x1=data.set1.x, y1=data.set1.y,
          x2=data.set2.x, y2=data.set2.y,
          x3=data.set3.x, y3=data.set3.y,
          x4=data.set4.x, y4=data.set4.y)
DataFrame(:x1 => data.set1.x, :y1 => data.set1.y,
          :x2 => data.set2.x, :y2 => data.set2.y,
          :x3 => data.set3.x, :y3 => data.set3.y,
          :x4 => data.set4.x, :y4 => data.set4.y)
DataFrame([:x1 => data.set1.x, :y1 => data.set1.y,
           :x2 => data.set2.x, :y2 => data.set2.y,
           :x3 => data.set3.x, :y3 => data.set3.y,
           :x4 => data.set4.x, :y4 => data.set4.y]);

[(i, v) for i in 1:4 for v in [:x, :y]]
[string(v, i) for i in 1:4 for v in [:x, :y]]
[string(v, i) => getproperty(data[i], v)
 for i in 1:4 for v in [:x, :y]]
DataFrame([string(v, i) => getproperty(data[i], v)
           for i in 1:4 for v in [:x, :y]]);

data_dict = Dict([string(v, i) => getproperty(data[i], v)
                  for i in 1:4 for v in [:x, :y]])
collect(data_dict)
DataFrame(data_dict)

df2 = DataFrame(x1=data.set1.x; copycols=false)

a = rand(10^6)
using BenchmarkTools
@btime df3 = DataFrame(x1 = $a)
@btime df3 = DataFrame(x1 = $a; copycols = false)

using RCall
r_df = R"data.frame(a=1:6, b=1:2, c=1:3)"
julia_df = rcopy(r_df)

data.set1
DataFrame(data.set1)
DataFrame([(a=1, b=2), (a=3, b=4), (a=5, b=6)])

using Statistics
using StatsBase
cor_mat = pairwise(cor, eachcol(aq1))

using Plots
heatmap(names(aq1), names(aq1), cor_mat;
        aspect_ratio=:equal, size=(400, 400),
        rightmargin=5Plots.mm)

data_dfs = map(DataFrame, data)
vcat(data_dfs.set1, data_dfs.set2, data_dfs.set3, data_dfs.set4)
vcat(data_dfs.set1, data_dfs.set2, data_dfs.set3, data_dfs.set4;
     source="source_id")
vcat(data_dfs.set1, data_dfs.set2, data_dfs.set3, data_dfs.set4;
     source="source_id"=>string.("set", 1:4))
reduce(vcat, collect(data_dfs);
       source="source_id"=>string.("set", 1:4))

df1 = DataFrame(a=1:3, b=11:13)
df2 = DataFrame(a=4:6, c=24:26)
vcat(df1, df2; cols=:union)

df3 = DataFrame(a=1, b=2)
df4 = DataFrame(b=2, a=1)
vcat(df3, df4)
vcat(df3, df4; cols=:orderequal)

df_agg = DataFrame()
append!(df_agg, data_dfs.set1)
append!(df_agg, data_dfs.set2)

df_agg2 = DataFrame()
append!(df_agg2, data.set1)
append!(df_agg2, data.set2)

df5 = DataFrame(a=1:3, b=11:13)
df6 = DataFrame(a=4:6, b=[14, missing, 16])
append!(df5, df6; promote=true)

df7 = DataFrame()
push!(df7, (a=1, b=2))
push!(df7, (a=3, b=4))

df8 = DataFrame(a=Int[], b=Int[])
push!(df8, [1, 2])
push!(df8, [3, 4])

function sim_step(current)
    dx, dy = rand(((1,0), (-1,0), (0,1), (0,-1)))
    return (x=current.x + dx, y=current.y + dy)
end

@btime rand(((1,0), (-1,0), (0,1), (0,-1)));

dx, dy = (10, 20)

using FreqTables
# using Tables
using Random

Random.seed!(1234);
proptable([rand(((1,0), (-1,0), (0,1), (0,-1))) for _ in 1:10^7])

walk = DataFrame(x=0, y=0)

for _ in 1:10
    current = walk[end, :]
    push!(walk, sim_step(current))
end

plot(walk.x, walk.y;
     legend=false,
     series_annotations=1:11,
     xticks=range(extrema(walk.x)...),
     yticks=range(extrema(walk.y)...))

extrema(walk.y)














