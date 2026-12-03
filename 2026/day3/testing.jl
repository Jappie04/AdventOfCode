include("../test_function.jl")
include("pathToInput.jl")
include("part1.jl")

test_files = [
    ("test_input1.txt", 1),
    ("test_input2.txt", 1),
    ("test_input3.txt", 1),
    ("test_input4.txt", 1),
    ("test_input5.txt", 2),
    ("test_input6.txt", 2),
    ("test_input7.txt", 2),
    ("test_input8.txt", 2),
    ("test_input9.txt", 5),
    ("test_input10.txt", 30)
]

testing(pathToInput, test_files, part1)
