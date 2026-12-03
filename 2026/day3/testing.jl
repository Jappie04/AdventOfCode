include("../test_function.jl")
include("pathToInput.jl")
include("part1.jl")
include("part2.jl")

test_files1 = [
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

test_files2 = [
    ("test_input11.txt", 1)
    ("test_input12.txt", 1)
    ("test_input13.txt", 1)
    ("test_input14.txt", 1)
    ("test_input15.txt", 6)
    ("test_input16.txt", 6)
    ("test_input17.txt", 5)
    ("test_input18.txt", 196)
]

test_files_only18 = [
    ("test_input17.txt", 5)
]

# testing(pathToInput, test_files1, part1)
testing(pathToInput, test_files2, part2)
# testing(pathToInput, test_files_only18, part2)
