defmodule Day7Part2 do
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
      |> count_timelines()
      |> dbg()
    end
  end

  defp parse_the_file(file_contents) do
    file_contents
    |> String.split("\n", trim: true)
    |> Enum.map(fn line -> String.graphemes(line) end)
    |> Enum.map(fn line -> Enum.map(line, fn elem ->
      cond do
        elem == "S" -> :start
        elem == "^" -> :split
        true -> :air
      end
    end) end)
  end


  @doc """
  wooohoo I love dp in elixir

  I feel like giving explanation

  So this is classic dp problem when you
  could just use backtracking + recursion to calculate
  the posibilities but you can do it in O(W*L) (width, length of the table)
  by counting how many timelines are on each cell in the table

  And then we get a bunch of cases like

    number       number
      \/   -->     \/
     :air        number

    or

    0,      number, 0              0, number, 0
             \/            ->           \/
    [:air, :split, :air]       [0 + number, 0 , 0 + number]

    (where this 0 + corresponds with the previous calculation at this place)

    so cases like

    [ 0,    1,      0,    2,      0]              [ 0, 1, 0,   2, 0 ]
                   \/                       -->          \/
    [:air, :split, :air, :split. :air]            [ 1, 0, 1+2, 0, 2]
  """
  def count_timelines(manifold) do
    width = manifold |> hd() |> length()

    start_col =
      manifold
      |> hd()
      |> Enum.find_index(&(&1 == :start))

    counts =
      List.duplicate(0, width)
      |> List.replace_at(start_col, 1)

    Enum.reduce(tl(manifold), counts, fn row, prev_counts ->

      next = List.duplicate(0, width)

      Enum.reduce(0..(width - 1), next, fn col, acc ->
        count = Enum.at(prev_counts, col)
        cell = Enum.at(row, col)

        cond do
          count == 0 ->
            acc

          cell == :split ->
            acc
            |> maybe_add(col - 1, count, width)
            |> maybe_add(col + 1, count, width)

          true ->
            List.update_at(acc, col, &(&1 + count))
        end
      end)
    end)
    |> Enum.sum()
  end

  defp maybe_add(acc, col, _value, width) when col < 0 or col >= width,
    do: acc

  defp maybe_add(acc, col, value, _width),
    do: List.update_at(acc, col, &(&1 + value))


end

Day7Part2.main(System.argv())
