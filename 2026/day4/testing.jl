include("../test_function.jl")
include("pathToInput.jl")
include("part1.jl")

test_files1 = [
    ("test_input2.txt", 3)
    # ("test_input3.txt", 2)
    # ("test_input4.txt", 5)
    # ("test_input5.txt", 4)
    # ("test_input6.txt", 1)
    # ("test_input7.txt", 1)
]

test_files_full = [
    ("test_input1.txt", 16)
]


testing(pathToInput, test_files1, part1)
# testing(pathToInput, test_files1, part1)