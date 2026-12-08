include("part1.jl")

function part2(fileName :: String) :: String
    (seed, passwordStart, passwordLength) = parseInput(fileName)
    passwordStart = 100000000000000 + passwordStart

    (extendedSeed, passwordStart) = extendSeedAlgorithm(seed, passwordStart, passwordLength)

    password = getPassword(extendedSeed, passwordStart, passwordLength)

    return password
end

password = part2("2026/day8/input/test_input.txt")