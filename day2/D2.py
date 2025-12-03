from math import log10

def is_invalid(number):
    number_len = int(log10(number)) + 1
    if number_len % 2 == 1:
        return False
    
    number_string = str(number)

    for i in range(number_len // 2):
        if number_string[i] != number_string[number_len // 2 + i]:
            return False
    
    return True
    

with open('day2.txt') as f:
    data = f.readline()

ranges = data.split(",")

for i, data in enumerate(ranges):
    ranges[i] = tuple(map(lambda x: int(x), ranges[i].split("-")))

result = 0

for start, stop in ranges:
    print(f"Looking at: ({start}-{stop})")
    for number in range(start, stop+1):
        if is_invalid(number):
            print(f"Found Invalid number: {number}")
            result += number


print(result)