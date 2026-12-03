input = open("2024/day2/input/input.txt").read().splitlines()
input_reports = [[int(level) for level in line.split()] for line in input]

# test_input = open("test_input.txt").read().splitlines()
# test_reports = [[int(level) for level in line.split()] for line in test_input]

def check_safety(report, skip):
    differences = []
    index1 = 0
    index2 = 1
    while index2 < len(report):
        if index2 == skip:
            index2 += 1
            if index2 == len(report):
                break
        if index1 == skip:
            if index1 == 0:
                index2 += 1
            index1 += 1
        differences.append(report[index1] - report[index2])
        index1 += 1
        index2 += 1
    # for index in range(len(report) - 1):
    #     differences.append(report[index] - report[index + 1])
    highest_value = max(differences)
    lowest_value = min(differences)
    if lowest_value * highest_value > 0 and abs(lowest_value) <= 3 and abs(highest_value) <= 3:
        return True
    return False

def count_safe_dampened_reports(reports):
    count = 0
    for report in reports:
        differences = []
        for index in range(len(report) - 1):
            differences.append(report[index] - report[index + 1])
        highest_value = max(differences)
        lowest_value = min(differences)
        if lowest_value * highest_value > 0 and abs(lowest_value) <= 3 and abs(highest_value) <= 3:
            count += 1
        else:
            for index in range(len(report)):
                if check_safety(report, index):
                    count += 1
                    break
    return count


print(count_safe_dampened_reports(input_reports))