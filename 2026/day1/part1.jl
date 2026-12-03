include("orderID.jl")

function part1(fileName :: String)
    order = orderID(fileName)

    answer = order[1] * order[2] * order[3]

    return answer
end