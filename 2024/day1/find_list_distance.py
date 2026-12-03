from input.list_input import left_list, right_list

list1_test = [3, 4, 2, 1, 3, 3]
list2_test = [4, 3, 5, 3, 9, 3]

print(len(left_list), len(right_list))


def find_total_distance(list1, list2):
    list1.sort()
    list2.sort()
    total_distance = 0
    for index in range(len(list1)):
        distance = abs(list1[index] - list2[index])
        total_distance += distance
    return total_distance



print(find_total_distance(left_list, right_list))


