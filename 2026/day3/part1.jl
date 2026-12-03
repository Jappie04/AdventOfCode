function part1(fileName :: String) :: Int
    file = open(fileName)

    include("parse_input.jl")

    xycoords, yxcoords, Nlines, Nchars = parse_input(file)

    Nsquares = 0
    for y in keys(yxcoords)
        for i in 1:length(yxcoords[y])
            left_x = yxcoords[y][i]
            for right_x in yxcoords[y][i+1:end]
                side_length = right_x - left_x
                if y + side_length ∈ xycoords[left_x] && y + side_length ∈ xycoords[left_x + side_length]
                    Nsquares += 1
                end
            end
        end
    end

    return Nsquares
end