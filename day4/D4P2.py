def convert_input(file_name):
    result = []
    for l in open(file_name, "r+"):
        sub_result = []
        for s in l.strip("\n"):
            sub_result.append(1 if s == '@' else 0)
        result.append(sub_result)

    return result


def input_to_adjacent_rols(input_tab):
    rows = len(input_tab)
    cols = len(input_tab[0]) if rows > 0 else 0

    result = [[0]*cols for _ in range(rows)]

    neighbors = [
        (-1, -1), (-1, 0), (-1, 1),
        (0, -1),          (0, 1),
        (1, -1), (1, 0), (1, 1)
    ]

    for i in range(rows):
        for j in range(cols):
            total = 0
            if input_tab[i][j] == 0:
                result[i][j] = 1000
                continue
            for di, dj in neighbors:
                ni, nj = i + di, j + dj
                if 0 <= ni < rows and 0 <= nj < cols:
                    total += input_tab[ni][nj]

            result[i][j] = total

    return result


def calculate_available_rols(adjacent_rols_counts, initial_rols):
    rows = len(adjacent_rols_counts)
    cols = len(adjacent_rols_counts[0]) if rows > 0 else 0
    res = 0
    for i in range(rows):
        for j in range(cols):
            if adjacent_rols_counts[i][j] < 4:
                res += 1
                initial_rols[i][j] = 0

    return res


def main(file_name):
    res = 0
    rols_state = convert_input(file_name)
    step_res = 1

    while step_res != 0:
        current_adjacent_rols = input_to_adjacent_rols(rols_state)

        step_res = calculate_available_rols(current_adjacent_rols, rols_state)

        # print(*rols_state, sep="\n")
        # print(step_res)

        res += step_res

    return res


print(main("day4.txt"))
