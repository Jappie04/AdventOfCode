include("pattern.jl")
function get_distance(program, current_pos)
    distance = 0
    for instruction in program
        new_pos = pattern[instruction]
        if new_pos > current_pos
            distance += new_pos - current_pos
        else
            distance += (length(pattern) - current_pos) + new_pos
        end
        current_pos = new_pos
    end
    return distance
end