from list_input import left_list, right_list
import sys

sys.setrecursionlimit(10000)

def similarity_recursion(list1, index1, list2, index2, similarity_score):
    if index1 < len(list1) and index2 < len(list2):
        if list1[index1] > list2[index2]:
            similarity_recursion(list1, index1, list2, index2 + 1, similarity_score)
        elif list1[index1] < list2[index2]:
            similarity_recursion(list1, index1 + 1, list2, index2, similarity_score)
        else:
            index2_temp = index2
            count = 0
            while list1[index1] == list2[index2_temp]:
                count += 1
                index2_temp += 1
            similarity_score += list1[index1] * count
            similarity_recursion(list1, index1 + 1, list2, index2, similarity_score)
    else:
        print(similarity_score)
        return
    

list1_test = [3, 4, 2, 1, 3, 3]
list2_test = [4, 3, 5, 3, 9, 3]
list1_test.sort()
list2_test.sort()


left_list.sort()
right_list.sort()


print(similarity_recursion(left_list, 0, right_list, 0, 0))