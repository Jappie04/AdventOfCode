include("part2.jl")
include("pathToInput.jl")

allPossibleValues = Set(0)
part2(pathToInput * "input.txt")
@show sum(allPossibleValues)
@show maximum(allPossibleValues)