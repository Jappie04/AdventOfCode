function part2(fileName :: String)
    include("parse_input.jl")
    file = open(fileName)

    xycoords, yxcoords, Nrows, Ncolumns = parse_input(file)

    Nsquares = 0
    for y₁ in keys(yxcoords)
        for i in 1:length(yxcoords[y₁])
            x₁ = yxcoords[y₁][i]
            for d in 0:(Nrows)
                y₂ = y₁ + d
                if haskey(yxcoords, y₂)
                    for x₂ in yxcoords[y₂]
                        if x₂ <= x₁
                            continue
                        end
                        r = x₂ - x₁
                        if x₁ - d >= 0 && y₁ + r + d <= Nrows
                            x₃ = x₂ - d
                            y₃ = y₂ + r
                            if haskey(xycoords, x₃) && y₃ ∈ xycoords[x₃]
                                x₄ = x₃ - r
                                y₄ = y₃ - d
                                if haskey(xycoords, x₄) && y₄ ∈ xycoords[x₄]
                                    Nsquares += 1
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return Nsquares
end