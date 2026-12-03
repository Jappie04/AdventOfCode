# pattern = ['r', 'o', 'y', 'g', 'b', 'v']

include("pattern.jl")

file = open("2026/day2/input.txt")
current_pos = pattern['r']
distance = 0
for instruction in readline(file)
    global current_pos
    new_pos = pattern[instruction]
    if new_pos > current_pos
        distance += new_pos - current_pos
    else
        distance += (length(pattern) - current_pos) + new_pos
    end
    current_pos = new_pos
end

answer = distance
@show answer