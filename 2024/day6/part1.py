test_input = list(open("2024/day6/input/input.txt").read())
# test_input = open("input.txt")


# row_length = 0
# index = 0
# for line in test_input:
#     if index == 1:
#         break
#     for char in line:
#         row_length += 1
#     index += 1  

row_length = 131
column_length = (len(test_input) - 1) // row_length
passed_coordinates = []
count = 1

def isInMap(coordinates, row_length, column_length):
    if coordinates[0] < 0 or coordinates[1] < 0 or coordinates[0] >= column_length or coordinates[1] >= row_length:
        return False
    return True

def return_coordinates(row_length, index):
    return (index // row_length, index % row_length)

def return_index(row_length, coordinates):
    return coordinates[0]  * row_length + coordinates[1] 

guard_index = test_input.index('^')
guard_coordinates = return_coordinates(row_length, guard_index)
passed_coordinates.append(guard_coordinates)

current_direction = (-1, 0)
while isInMap(guard_coordinates, row_length, column_length):
    if test_input[return_index(row_length=row_length, coordinates=(guard_coordinates[0] + current_direction[0], guard_coordinates[1] + current_direction[1]))] == '#':
        current_direction = (current_direction[0] * current_direction[1] + current_direction[1], current_direction[0] * current_direction[1] + current_direction[0] * -1)
        # print(f"current direction: {current_direction}")
    else:
        guard_coordinates = (guard_coordinates[0] + current_direction[0], guard_coordinates[1] + current_direction[1])
        if guard_coordinates not in passed_coordinates:
            # print(guard_coordinates)
            passed_coordinates.append(guard_coordinates)
            count += 1
        # print(f"guard coordinates: {guard_coordinates}")


print(count)



