include("orderID.jl")

function part2(fileName :: String)
    order = orderID(fileName)

    answer = order[end] * order[end-1] * order[end-2]

    return answer
end