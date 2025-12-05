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
        |> String.split("-")
        |> Enum.map(fn number -> if number != "", do: String.to_integer(number) end)
      end)
      |> pop_available_ingridients()
      |> determine_fresh_ingridients()
      |> dbg()
    end
  end

  defp pop_available_ingridients(list) do
    list
    |> Enum.reduce(%{fresh_ranges: [], available_ingridients: []},
      fn elem, %{fresh_ranges: fresh_ranges, available_ingridients: available_ingridients} ->
        cond do
          is_nil(hd(elem)) -> %{fresh_ranges: fresh_ranges, available_ingridients: available_ingridients}
          length(elem) == 2 -> %{fresh_ranges: [elem | fresh_ranges], available_ingridients: available_ingridients}
          true -> %{fresh_ranges: fresh_ranges, available_ingridients: [hd(elem) | available_ingridients]}
        end
      end)
  end

  defp determine_fresh_ingridients(%{fresh_ranges: fresh_ranges, available_ingridients: available_ingridients}) do
    Enum.sum_by(available_ingridients, fn ingridient ->
      if Enum.any?(fresh_ranges, fn range -> ingridient >= Enum.at(range, 0) and ingridient <= Enum.at(range, 1) end) do
        1
      else
        0
      end
    end)
  end

end

Day3Part1.main(System.argv())
