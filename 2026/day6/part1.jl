# 7-8
# 6-9,8
# 1-4,6
# 5-7,6,2
# 9-2,4
# 3-1
# 8-3

function part1(fileName :: String)
    file = open(fileName)

    allIDs = Dict()
    IDToIndex = Dict()
    indexToID = Dict()
    index = 1
    for line in readlines(file)
        IDThenAdjacent = split(line, '-')
        ID = parse(Int, IDThenAdjacent[1])
        index = addIDToIndex(ID, index, IDToIndex, indexToID)
        adjacent = split(IDThenAdjacent[2], ',')
        for i in eachindex(adjacent)
            adjacentToAdd = parse(Int, adjacent[i])
            index = addIDToIndex(adjacentToAdd, index, IDToIndex, indexToID)
            if i == 1
                allIDs[ID] = [adjacentToAdd]
            else
                push!(allIDs[ID], adjacentToAdd)
            end
        end        
    end
    numberOfIDs = index - 1

    adjacancyMatrix = zeros(Int, (numberOfIDs, numberOfIDs))
    for i in 1:numberOfIDs
        adjacancyMatrix[i, i] = 1
    end

    for firstID in keys(allIDs)
        for secondID in allIDs[firstID]
            adjacancyMatrix[IDToIndex[firstID], IDToIndex[secondID]] = 1
            adjacancyMatrix[IDToIndex[secondID], IDToIndex[firstID]] = 1
        end
    end

    numberOfSquaresToCheck = (sqrt(numberOfIDs) - 1) ÷ 2
    numberOfPointsLeft = numberOfIDs
    for i in 1:numberOfSquaresToCheck
        edgeIDs = []
        for i in 1:numberOfIDs
            numberOfAdjacents = sum(adjacancyMatrix[:, i])
            if numberOfAdjacents < 5
                if numberOfAdjacents != 0
                    push!(edgeIDs, i)
                end
            end
        end

        numberOfPointsLeft -= length(edgeIDs)
        for edgeID in edgeIDs
            adjacancyMatrix[:, edgeID] = zeros(numberOfIDs)
            adjacancyMatrix[edgeID, :] = zeros(numberOfIDs)
        end
    end

    middle = 0
    for i in 1:numberOfIDs
        if sum(adjacancyMatrix[:, i]) >= 1
            middle = i
            break
        end
    end

    @show indexToID[middle]


end

function showMatrix(matrix)
    show(IOContext(stdout, :limit => false), MIME"text/plain"(), matrix)
    println("")
end

function addIDToIndex(ID, index, dict, dict2)
    if ! haskey(dict, ID)
        dict[ID] = index
        dict2[index] = ID
        index += 1
    end
    return index
end


