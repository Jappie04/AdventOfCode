include("part1.jl")
include("part2.jl")

include("pathToInput.jl")
fileName = pathToInput * "input.txt"

answer1 = part1(fileName)
answer2 = part2(fileName)

println("Answer to part 1 is $(answer1)")
println("Answer to part 2 is $(answer2)")