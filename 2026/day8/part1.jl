function part1(fileName :: String) :: String
    input = parseInput(fileName)
    seed = input[1]
    passwordStart = parse(Int, input[2])
    passwordLength = parse(Int, input[3])
    
    extendedSeed = extendSeedAlgorithm(seed, passwordStart + passwordLength)

    password = extendedSeed[passwordStart:passwordStart + passwordLength - 1]

    return password
end

function parseInput(fileName :: String) :: Vector{String}
inputFile = open(fileName)
    
    input = []
    for line in readlines(inputFile)
        push!(input, split(line)[end])
    end
    close(inputFile)

    return input
end

function extendSeedAlgorithm(seed :: String, maxLength :: Int) :: String
    N = 1
    while length(seed) < maxLength
        toCopy = seed[N:N+N-1]
        reverseToCopy = toCopy[end:-1:1]

        seed *= reverseToCopy

        N += 1
    end

    return seed
end

password = part1("2026/day8/input/input.txt")
@show password