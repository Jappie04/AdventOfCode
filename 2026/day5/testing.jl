include("part1.jl")
include("pathToInput.jl")


allPossibleValues = Set(0)
part1(pathToInput * "input.txt")
println(sum(allPossibleValues))