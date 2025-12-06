defmodule Day6Part2 do
  @moduledoc """
  This one in elixir was pain in the ass ngl xD
  """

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
  rows =
    file_contents
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)

  max_len = rows |> Enum.map(&length/1) |> Enum.max()

  matrix =
    rows
    |> Enum.map(fn row -> row ++ List.duplicate(" ", max_len - length(row)) end)

  columns =
    matrix
    |> Enum.zip()
    |> Enum.map(&Tuple.to_list/1)

  columns = Enum.reverse(columns)

  problems =
    columns
    |> Enum.chunk_by(fn col -> Enum.all?(col, &(&1 == " ")) end)
    |> Enum.reject(fn chunk ->
      Enum.all?(chunk, fn col -> Enum.all?(col, &(&1 == " ")) end)
    end)

  Enum.map(problems, fn cols ->
    operator =
      cols
      |> List.last()
      |> List.last()

    digit_cols =
      cols
      |> Enum.map(&Enum.drop(&1, -1))

    numbers =
      digit_cols
      |> Enum.map(&Enum.join/1)
      |> Enum.map(&String.trim/1)
      |> Enum.reject(&(&1 == ""))
      |> Enum.map(&String.to_integer/1)

    %{numbers: numbers, operator: operator}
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

Day6Part2.main(System.argv())
