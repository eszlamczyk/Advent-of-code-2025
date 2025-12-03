defmodule Day3Part2 do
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

  # This is abomination BUT it is O(N)
  # I could just create a custom sorter with the number & index logic
  # but I love CHAOS
  defp get_highest_number(list_of_numbers) do
    list_len = length(list_of_numbers)

    list_of_numbers
    |> Enum.with_index()
    |> Enum.reduce_while(
      %{
        first: 0, second: 0, third: 0, fourth: 0, fifth: 0, sixth: 0,
        seventh: 0, eighth: 0, ninth: 0, tenth: 0, eleventh: 0, twelfth: 0
      },
      fn {number, index},
        %{
          first: first, second: second, third: third, fourth: fourth,
          fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
          ninth: ninth, tenth: tenth, eleventh: eleventh, twelfth: twelfth
        } ->

        cond do
          index + 11 < list_len and number > first ->
            {:cont,
            %{first: number, second: 0, third: 0, fourth: 0, fifth: 0, sixth: 0,
              seventh: 0, eighth: 0, ninth: 0, tenth: 0, eleventh: 0, twelfth: 0}}

          index + 10 < list_len and number > second ->
            {:cont,
            %{first: first, second: number, third: 0, fourth: 0, fifth: 0, sixth: 0,
              seventh: 0, eighth: 0, ninth: 0, tenth: 0, eleventh: 0, twelfth: 0}}

          index + 9 < list_len and number > third ->
            {:cont,
            %{first: first, second: second, third: number, fourth: 0, fifth: 0,
              sixth: 0, seventh: 0, eighth: 0, ninth: 0, tenth: 0, eleventh: 0,
              twelfth: 0}}

          index + 8 < list_len and number > fourth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: number, fifth: 0,
              sixth: 0, seventh: 0, eighth: 0, ninth: 0, tenth: 0, eleventh: 0,
              twelfth: 0}}

          index + 7 < list_len and number > fifth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: number, sixth: 0, seventh: 0, eighth: 0, ninth: 0, tenth: 0,
              eleventh: 0, twelfth: 0}}

          index + 6 < list_len and number > sixth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: number, seventh: 0, eighth: 0, ninth: 0,
              tenth: 0, eleventh: 0, twelfth: 0}}

          index + 5 < list_len and number > seventh ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: number, eighth: 0, ninth: 0,
              tenth: 0, eleventh: 0, twelfth: 0}}

          index + 4 < list_len and number > eighth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: number,
              ninth: 0, tenth: 0, eleventh: 0, twelfth: 0}}

          index + 3 < list_len and number > ninth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
              ninth: number, tenth: 0, eleventh: 0, twelfth: 0}}

          index + 2 < list_len and number > tenth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
              ninth: ninth, tenth: number, eleventh: 0, twelfth: 0}}

          index + 1 < list_len and number > eleventh ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
              ninth: ninth, tenth: tenth, eleventh: number, twelfth: 0}}

          index < list_len and number > twelfth ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
              ninth: ninth, tenth: tenth, eleventh: eleventh, twelfth: number}}

          true ->
            {:cont,
            %{first: first, second: second, third: third, fourth: fourth,
              fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
              ninth: ninth, tenth: tenth, eleventh: eleventh, twelfth: twelfth}}
        end
      end
    )
    |> then(fn %{
          first: first, second: second, third: third, fourth: fourth,
          fifth: fifth, sixth: sixth, seventh: seventh, eighth: eighth,
          ninth: ninth, tenth: tenth, eleventh: eleventh, twelfth: twelfth
        } ->
          twelfth + eleventh * 10 + tenth * 100 + ninth * 1000 + eighth * 10000 + seventh * 100000 + sixth * 1000000 + fifth * 10000000 + fourth * 100000000 + third * 1000000000 + second * 10000000000 + first * 100000000000
        end)
  end

end

Day3Part2.main(System.argv())
