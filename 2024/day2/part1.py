input = open("2024/day2/input/input.txt").read().splitlines()
input_reports = [[int(level) for level in line.split()] for line in input]

# test_input = open("test_input.txt").read().splitlines()
# test_reports = [[int(level) for level in line.split()] for line in test_input]

def count_safe_reports(reports):
    count = 0
    for report in reports:
        differences = []
        for index in range(len(report) - 1):
            differences.append(report[index] - report[index + 1])
        highest_value = max(differences)
        lowest_value = min(differences)
        if lowest_value * highest_value > 0 and abs(lowest_value) <= 3 and abs(highest_value) <= 3:
            count += 1
    return count

print(count_safe_reports(input_reports))

