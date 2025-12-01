result = 0
initial = 50
previous_100, previous_0 = False, False
for i, l in enumerate(open("day1.txt", "r+")):
    right = l[0] == "R"
    number = int(l[1:])
    if right:
        initial += number
    else:
        initial -= number

    # print(f"{i}, {l[:-1]}")

    # print(f"BEFORE initial {initial} result {result}")

    # extremaly dirty

    while initial < 0:
        if previous_0:
            previous_0 = False
        else:
            result += 1
        initial += 100

    while initial > 100:
        if previous_100:
            previous_100 = False
        else:
            result += 1
        initial -= 100

    if initial == 0 or initial == 100:
        result += 1

    previous_0 = initial == 0
    previous_100 = initial == 100

    # print(
    #    f"AFTER initial {initial} result {result} previous {previous_0, previous_100}")

print(result)
