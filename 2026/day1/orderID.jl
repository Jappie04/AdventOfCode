function orderID(fileName :: String)
    file = open(fileName)
    all_ID = Dict()
    order = []
    for line in readlines(file)
        ID = parse(Int, line)
        if ID in keys(all_ID)
            all_ID[ID] += 1
            index = findall(x->x==ID, order)[1]
            while index > 1 && all_ID[ID] > all_ID[order[index - 1]]
                ID_to_replace = order[index - 1]
                order[index - 1] = ID
                order[index] = ID_to_replace
                index -= 1
            end
        else
            all_ID[ID] = 1
            push!(order, ID)
        end
    end
    return order
end