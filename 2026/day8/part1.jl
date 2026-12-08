function part1(fileName :: String) :: String
    (seed, passwordStart, passwordLength) = parseInput(fileName)
    
    (extendedSeed, passwordStart) = extendSeedAlgorithm(seed, passwordStart, passwordLength)

    password = getPassword(extendedSeed, passwordStart, passwordLength)
    return password
end

function parseInput(fileName :: String) :: Tuple{String, Int, Int}
inputFile = open(fileName)
    
    input = []
    for line in readlines(inputFile)
        push!(input, split(line)[end])
    end
    close(inputFile)

    seed = input[1]
    passwordStart = parse(Int, input[2])
    passwordLength = parse(Int, input[3])
    return (seed, passwordStart, passwordLength)
end

function extendSeedAlgorithm(seed :: String, passwordStart :: Int, passwordLength :: Int) :: Tuple{String, Int}
    maxLength = passwordStart + passwordLength
    nIterations = trunc(Int, (-1 + sqrt(1 - 4 * (-2) * (maxLength - length(seed)))) / 2)
    for N in 1:nIterations+1
        toCopy = seed[1:N]
        reverseToCopy = toCopy[end:-1:1]

        seed *= reverseToCopy
        seed = seed[2:end]

        passwordStart -= 1
    end

    return (seed, passwordStart)
end

function getPassword(extendedSeed, passwordStart, passwordLength)
    return extendedSeed[passwordStart:passwordStart + passwordLength - 1]
end

password = part1("2026/day8/input/test_input.txt")
@show password



