include("../test_function.jl")

include("part1.jl")
include("part2.jl")

include("pathToInput.jl")

test_files1 = [
    ("test_input0.txt", 16),
    ("test_input1.txt", 11),
    ("test_input2.txt", 30),
    ("test_input3.txt", 35)
]
test_files2 = [
    ("test_input4.txt", 32),
    ("test_input5.txt", 33),
    ("test_input6.txt", 55),
    ("test_input7.txt", 103)
]

testing(pathToInput, test_files1, part1)
testing(pathToInput, test_files2, part2)