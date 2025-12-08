defmodule Day8Part2 do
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
      |> calculate_permutations()
      |> connect_until_single_circuit()
      |> elem(0)
      |> then(& Enum.at(elem(&1, 0), 0) * Enum.at(elem(&1, 1), 0))
      |> dbg()
    end
  end

  defp parse_the_file(file_contents) do
      file_contents
      |> String.split("\n", trim: true)
      |> Enum.map(fn line -> String.split(line, ",") end)
      |> Enum.map(fn row -> Enum.map(row, &String.to_integer/1) end)
  end

  defp calculate_permutations(array) do
    Enum.flat_map(array, fn elem ->
      Enum.map(array, fn second_elem ->
        if elem != second_elem do
          {elem, second_elem, calculate_distance(elem, second_elem)}
        end
      end)
    end)
    |> Enum.filter(& &1)
    |> Enum.uniq_by(fn {a, b, dist} -> if hd(a) < hd(b), do: {a,b,dist}, else: {b,a,dist} end)
    |> Enum.sort_by(fn {_a, _b ,dist} -> dist end)
  end

  defp calculate_distance(array1, array2) do
    Enum.zip(array1, array2)
    |> Enum.map(fn {a,b} -> (a - b)**2 end)
    |> Enum.sum()
    |> :math.sqrt()
  end

  defp connect_until_single_circuit(array) do
    all_boxes = array |> Enum.flat_map(fn {a,b,_} -> [a,b] end) |> Enum.uniq()

    Enum.reduce_while(array, {[], nil}, fn {a, b, _dist}, {connected_circuits, _last_pair} ->
      {updated_circuits, merged} = merge_circuits(connected_circuits, a, b)

      # Check if we now have only one circuit containing all boxes
      if length(updated_circuits) == 1 and Enum.sort(Enum.at(updated_circuits, 0)) == Enum.sort(all_boxes) do
        {:halt, {{a, b}, updated_circuits}}
      else
        {:cont, {updated_circuits, merged}}
      end
    end)
  end

  # rewrited for readability
  defp merge_circuits(circuits, a, b) do
    case {Enum.find(circuits, fn c -> a in c end), Enum.find(circuits, fn c -> b in c end)} do
      {nil, nil} ->
        {[[a, b] | circuits], {a,b}}

      {circuit_a, nil} ->
        updated = List.update_at(circuits, Enum.find_index(circuits, &(&1 == circuit_a)), fn c -> [b | c] end)
        {updated, {a,b}}

      {nil, circuit_b} ->
        updated = List.update_at(circuits, Enum.find_index(circuits, &(&1 == circuit_b)), fn c -> [a | c] end)
        {updated, {a,b}}

      {circuit_a, circuit_b} when circuit_a == circuit_b ->
        {circuits, nil}

      {circuit_a, circuit_b} ->
        new_circuit = circuit_a ++ circuit_b
        updated =
          circuits
          |> List.delete(circuit_a)
          |> List.delete(circuit_b)
          |> List.insert_at(0, new_circuit)

        {updated, {a,b}}
    end
  end
end

Day8Part2.main(System.argv())
