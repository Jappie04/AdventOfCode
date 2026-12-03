include("pattern.jl")

function part1(fileName :: String)
    file = open(fileName)
    current_pos = pattern['r']
    distance = 0
    for instruction in readline(file)
        new_pos = pattern[instruction]
        if new_pos > current_pos
            distance += new_pos - current_pos
        else
            distance += (length(pattern) - current_pos) + new_pos
        end
        current_pos = new_pos
    end
    close(file)
    return distance
end
