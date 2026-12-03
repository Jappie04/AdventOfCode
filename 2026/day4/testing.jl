include("../test_function.jl")
include("pathToInput.jl")
include("part1.jl")

test_files1 = [
    ("test_input1.txt", nothing)
]

testing(pathToInput, test_files1, part1)