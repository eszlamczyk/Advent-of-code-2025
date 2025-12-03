defmodule Day3Part1 do
  def main(args) do
    case args do
      [file] -> perform_the_quest(file)

      _ -> IO.puts("Please provide a file")
    end
  end

  defp perform_the_quest(file_name) do
    with {:ok, file_contents} <- File.read(file_name) do
      file_contents
      |> String.split("\n")
      |> Enum.map(fn string ->
        string
        |> String.graphemes()
        |> Enum.map(fn letter -> String.to_integer(letter) end)
      end)
      |> Enum.map(&get_highest_number/1)
      |> Enum.sum()
      |> IO.puts()
    end
  end

  defp get_highest_number(list_of_numbers) do
    list_of_numbers
    |> Enum.with_index()
    |> Enum.reduce_while(%{first: 0, second: 0}, fn {number, index}, %{first: first, second: second} ->
      cond do
        index == length(list_of_numbers) - 1 ->
          {:halt, %{first: first, second: max(number, second)}}
        number > first ->
          {:cont, %{first: number, second: 0}}
          number > second ->
            {:cont, %{first: first, second: number}}
        true ->
          {:cont , %{first: first, second: second}}
      end
    end)
    |> then(fn %{first: first, second: second} -> first * 10 + second end)
  end
end

Day3Part1.main(System.argv())
