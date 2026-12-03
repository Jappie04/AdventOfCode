file = open("2026/day3/input/input.txt")

xycoords = Dict()
yxcoords = Dict()
y = 1
for line in readlines(file)
    x = 1
    for char in line
        if char == '#'
            if x ∉ keys(xycoords)
                xycoords[x] = [y]
            else
                push!(xycoords[x], y)
            end
            if y ∉ keys(yxcoords)
                yxcoords[y] = [x]
            else
                push!(yxcoords[y], x)
            end
        end
        x += 1
    end
    y += 1
end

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

@show Nsquares

;