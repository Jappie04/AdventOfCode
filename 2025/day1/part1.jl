init_pos = 50
open("2025/day1/input/input.txt") do f
    current_pos = init_pos
    # println(current_pos)
    number_of_zeros = 0
    line = 0
    while ! eof(f)
        line += 1
        s = readline(f)
        rotation_direction = s[1]
        rotation_amount = parse(Int, s[2:end])
        if rotation_direction == 'R'
            current_pos += rotation_amount
            if current_pos > 99
                current_pos = current_pos % 100
            end
        elseif rotation_direction == 'L'
            current_pos -= rotation_amount
            if current_pos < 0
                remainder = - (current_pos % 100)
                if remainder == 0
                    current_pos = 99
                else
                    current_pos = 100 - remainder
                end
            end
        else
            println(typeof(rotation_direction))
            print("Another direction has been detected, aborting...")
            exit(1)
        end
        if current_pos == 0
            number_of_zeros += 1
        end

        # println(rotation_direction, rotation_amount, " ", current_pos)
        # println(current_pos)
        # println(number_of_zeros)

        # if line == 100
        #     exit(0)
        # end
    end
    println(number_of_zeros)
end

