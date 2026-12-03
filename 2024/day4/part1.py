test_input = open("2024/day4/input/test_input").read()

row_length = 11

def count_XMAS(input, row_length):
    count = 0
    for index in range(len(input)):
        if input[index] == 'X':
            if index % (row_length) <= row_length - 4:
                if input[slice(index, index+4)] == "XMAS":
                    count += 1
            if index % (row_length) >= 3:
                if input[slice(index, index-4, -1)] == "XMAS":
                    count += 1
            
    return count


print(count_XMAS(test_input, 11))
