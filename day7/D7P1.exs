defmodule Day7Part1 do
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
      |> calculate_splits()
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

  defp calculate_splits(manifold) do
    Enum.reduce(manifold, %{index: 0, splits: 0, beamed_manifold: []}, fn line, %{index: index, splits: splits, beamed_manifold: beamed_manifold} ->
      if index == 0 do
        %{index: 1, splits: splits, beamed_manifold: line}
      else
        {new_beam_line, new_splits} =
          Enum.zip(beamed_manifold, line)
          |> Enum.map_reduce(0, fn combined_parts, acc ->
            case combined_parts do
              {:start, :air} -> {:beam, acc}
              {:start, :split} -> {:succesfull_split, acc + 1}
              {:beam, :air} -> {:beam, acc}
              {:beam, :split} -> {:succesfull_split, acc + 1}
              {_, lower_part} -> {lower_part, acc}
            end
          end)

        expanded_beam =
          new_beam_line
          |> Enum.with_index()
          |> Enum.map(fn {cell, idx} ->
            left  = idx - 1
            right = idx + 1

            cond do
              left >= 0 and Enum.at(new_beam_line, left) == :succesfull_split and cell == :air ->
                :beam

              right < length(new_beam_line) and
                  Enum.at(new_beam_line, right) == :succesfull_split and cell == :air ->
                :beam

              true ->
                cell
            end
          end)

        %{
          index: index + 1,
          splits: splits + new_splits,
          beamed_manifold: expanded_beam
        }
      end
    end )
  end

end

Day7Part1.main(System.argv())
