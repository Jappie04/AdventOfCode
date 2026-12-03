# test_input = "xmul(2,4)%&mul[3,7]!@^do_not_mul(5,5)+mul(32,64]then(mul(11,8)mul(8,5))"

test_input = open("2024/day3/input/input.txt").read()

integers = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]

total_number = 0
index = 0
do = True
while index < len(test_input):
    if test_input[index] ==  'm' and do:
        if test_input[slice(index,index+4)] == "mul(":
            index += 4
            if test_input[index] in integers:
                first_number_list = []
                while test_input[index] in integers:
                    first_number_list.append(test_input[index])
                    index += 1
                if test_input[index] == ',':
                    index += 1
                    second_number_list = []
                    while test_input[index] in integers:
                        second_number_list.append(test_input[index])
                        index += 1
                    if test_input[index] == ')':
                        first_number = 0
                        second_number = 0
                        for index1 in range(len(first_number_list)):
                            first_number += int(first_number_list[index1]) * 10 ** (len(first_number_list) - index1 - 1)
                        for index2 in range(len(second_number_list)):
                            second_number += int(second_number_list[index2]) * 10 ** (len(second_number_list) - index2 - 1)
                        total_number += first_number * second_number
                    else:
                        index += 1
                else:
                    index += 1
            else:
                index += 1
        else:
            index += 1
    elif test_input[index] == 'd':
        if test_input[slice(index,index+4)] == "do()":
            do = True
            index += 1
        elif test_input[slice(index,index+7)] == "don't()":
            do = False
            index += 1
        else:
            index += 1
    
    else:
        index += 1

print(total_number)




