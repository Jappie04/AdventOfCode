function parse_input(file)
    xycoords = Dict()
    yxcoords = Dict()
    y = 1
    Nlines = 0
    for line in readlines(file)
        if Nlines == 0
            global Nchars = length(line)
        end
        Nlines += 1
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
    close(file)
    return xycoords, yxcoords, Nlines, Nchars
end