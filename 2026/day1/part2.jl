include("orderID.jl")

order = orderID("2026/day1/input/input.txt")

answer = order[end] * order[end-1] * order[end-2]