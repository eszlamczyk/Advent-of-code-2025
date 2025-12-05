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
      |> parse_ranges()
      |> merge_ranges()
      |> count_ids()
      |> dbg()
    end
  end

  defp parse_ranges(contents) do
    contents
    |> String.split("\n")
    |> Enum.flat_map(fn line ->
      case String.split(line, "-") do
        [a, b] -> [{String.to_integer(a), String.to_integer(b)}]
        _ -> []
      end
    end)
  end

  defp merge_ranges(ranges) do
    ranges
    |> Enum.sort()
    |> Enum.reduce([], fn {start, stop}, acc ->
      case acc do
        [] ->
          [{start, stop}]

        [{s, e} | rest] ->
          if start <= e + 1 do
            [{s, max(e, stop)} | rest]
          else
            [{start, stop} | acc]
          end
      end
    end)
    |> Enum.reverse()
  end

  defp count_ids(ranges) do
    Enum.reduce(ranges, 0, fn {a, b}, acc -> acc + (b - a + 1) end)
  end
end

Day3Part1.main(System.argv())
