include("get_distance.jl")

function part2(fileName :: String) :: Int
    file = open(fileName)

    pattern_list = ['r', 'o', 'y', 'g', 'b', 'v']
    current_pos = pattern['r']

    all_instructions = Dict(instruction => 0 for instruction in pattern_list)
    for instruction in readline(file)
        all_instructions[instruction] += 1
    end

    new_program :: Vector{Char} = []
    for i in 1:sum(values(all_instructions))
        index_instruction = current_pos
        while all_instructions[pattern_list[index_instruction]] == 0
            index_instruction -= 1
            if index_instruction == 0
                index_instruction = 6
            end
        end
        current_pos = index_instruction
        push!(new_program, pattern_list[current_pos])
        all_instructions[pattern_list[current_pos]] -= 1
    end

    return get_distance(new_program, 1)
end