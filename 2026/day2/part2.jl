include("pattern.jl")
file = open("2026/day2/input/input.txt")

pattern_list = ['r', 'o', 'y', 'g', 'b', 'v']
current_pos = pattern['r']

all_instructions = Dict(instruction => 0 for instruction in pattern_list)
for instruction in readline(file)
    all_instructions[instruction] += 1
end

new_program = []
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

include("get_distance.jl")

get_distance(new_program, 1)