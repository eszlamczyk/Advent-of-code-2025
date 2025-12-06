defmodule Day6Part1 do
  def main(args) do
    case args do
      [file] -> perform_the_quest(file)

      _ -> IO.puts("Please provide a file")
    end
  end

  defp perform_the_quest(file_name) do
    with {:ok, file_contents} <- File.read(file_name) do
      file_contents
      |> parse_the_file()
      |> Enum.map(&perform_math/1)
      |> Enum.sum()
      |> dbg()
    end
  end

  defp parse_the_file(file_contents) do
    pre_fliped_data =
      file_contents
      |> String.split("\n", trim: true)
      |> Enum.map(fn line -> String.split(line) end)

    {number_rows, [operator_row]} =
      pre_fliped_data
      |> Enum.split(-1)

    number_rows
    |> Enum.map(fn row -> Enum.map(row, &String.to_integer/1) end)
    |> Enum.zip()
    |> Enum.zip(operator_row)
    |> Enum.map(fn {numbers, operator} ->
      %{numbers: Tuple.to_list(numbers), operator: operator}
    end)
  end

  defp perform_math(%{numbers: numbers, operator: "+"}) do
    numbers
    |> Enum.sum()
  end

  defp perform_math(%{numbers: numbers, operator: "*"}) do
    numbers
    |> Enum.reduce(fn el, acc -> acc * el end)
  end
end

Day6Part1.main(System.argv())
