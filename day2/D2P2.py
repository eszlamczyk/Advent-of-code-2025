
def is_invalid(number):
    s = str(number)
    return s in (s + s)[1:-1]

tests = [12341234, 123123123, 1212121212, 1111111, 12345]

for t in tests:
    print(t, is_invalid(t))
    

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