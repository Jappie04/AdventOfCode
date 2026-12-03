include("../test_function.jl")

include("part1.jl")
include("part2.jl")

include("pathToInput.jl")

test_files1 = [("test_input.txt", 186276)]
test_files2 = [("test_input.txt", 193050)]

testing(pathToInput, test_files1, part1)
testing(pathToInput, test_files2, part2)