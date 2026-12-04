function part1(fileName :: String) :: Any
    file = open(fileName)
    for line in readlines(file)
        barcode_length = length(line)

        @show barcode_length
    end

    close(file)
    return
end