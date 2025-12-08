defmodule Day8Part1 do
  def main(args) do
    case args do
      [file, size] -> perform_the_quest(file, String.to_integer(size))

      _ -> IO.puts("Please provide a file")
    end
  end

  defp perform_the_quest(file_name, size) do
    with {:ok, file_contents} <- File.read(file_name) do
      file_contents
      |> parse_the_file()
      |> calculate_permutations()
      |> connect_the_boxes(size)
      |> Enum.take(3)
      |> Enum.reduce(1, fn elem, acc -> length(elem) * acc end)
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

  defp connect_the_boxes(array, size) do
    all_boxes = array |> Enum.flat_map(fn {a,b,_} -> [a,b] end) |> Enum.uniq()

    Enum.reduce_while(array, %{size_left: size, connected_circuits: []}, fn {a, b, _dist},
                                                            %{size_left: size_left, connected_circuits: connected_circuits} = acc ->

      #IO.puts("\n--- Iteration ---")
      #IO.inspect({a, b}, label: "Pair")
      #IO.inspect(acc, label: "Accumulator BEFORE")

      cond do
        size_left == 0 ->
          #IO.puts("Halting: size_left reached 0")
          {:halt, acc}

        Enum.any?(connected_circuits, fn c -> a in c end) and
        Enum.any?(connected_circuits, fn c -> b in c end) ->
          #IO.puts("Both a and b already in circuits")

          index_a = Enum.find_index(connected_circuits, fn c -> a in c end)
          index_b = Enum.find_index(connected_circuits, fn c -> b in c end)

          #IO.inspect(index_a, label: "index_a")
          #IO.inspect(index_b, label: "index_b")

          if index_a == index_b do
            #IO.puts("Same circuit, skipping")
            {:cont, %{size_left: size_left - 1 , connected_circuits: connected_circuits}}
          else
            #IO.puts("Different circuits → merging")

            merged =
              Enum.at(connected_circuits, index_a) ++
              Enum.at(connected_circuits, index_b)

            #IO.inspect(merged, label: "Merged circuit")

            new_list =
              connected_circuits
              |> List.delete_at(max(index_a, index_b))
              |> List.delete_at(min(index_a, index_b))
              |> List.insert_at(0, merged)

            #IO.inspect(new_list, label: "connected_circuits AFTER merge")

            {:cont, %{size_left: size_left - 1, connected_circuits: new_list}}
          end

        Enum.any?(connected_circuits, fn circuit -> a in circuit end) ->
          #IO.puts("Found existing circuit containing a=#{a}")

          index =
            Enum.find_index(connected_circuits, fn circuit -> a in circuit end)

          #IO.inspect(index, label: "index of circuit containing a")

          updated =
            List.update_at(connected_circuits, index, fn circuit -> [b | circuit] end)

          #IO.inspect(updated, label: "connected_circuits AFTER adding b to circuit")

          {:cont, %{size_left: size_left - 1, connected_circuits: updated}}

        Enum.any?(connected_circuits, fn circuit -> b in circuit end) ->
          #IO.puts("Found existing circuit containing b=#{b}")

          index =
            Enum.find_index(connected_circuits, fn circuit -> b in circuit end)

          #IO.inspect(index, label: "index of circuit containing b")

          updated =
            List.update_at(connected_circuits, index, fn circuit -> [a | circuit] end)

          #IO.inspect(updated, label: "connected_circuits AFTER adding a to circuit")

          {:cont, %{size_left: size_left - 1, connected_circuits: updated}}

        true ->
          #IO.puts("Neither a nor b present → starting new circuit")

          new_list = [[a, b] | connected_circuits]

          #IO.inspect(new_list, label: "connected_circuits AFTER new circuit")

          {:cont, %{size_left: size_left - 1, connected_circuits: new_list}}
      end
    end)

    |> Map.fetch!(:connected_circuits)
    |> then(fn circuits ->
      circuits ++
        (all_boxes
        |> Enum.reject(fn box ->
          Enum.any?(circuits, fn c -> box in c end)
        end)
        |> Enum.map(&[&1]))
    end)
    |> normalize_circuits()
    |> Enum.sort_by(&length/1, :desc)
  end

  defp normalize_circuits(circuits) do
    {result, _seen} =
      Enum.reduce(circuits, {[], MapSet.new()}, fn circuit, {acc, seen} ->
        {kept, seen} =
          Enum.reduce(circuit, {[], seen}, fn item, {kept_acc, seen_acc} ->
            if MapSet.member?(seen_acc, item) do
              {kept_acc, seen_acc}
            else
              {[item | kept_acc], MapSet.put(seen_acc, item)}
            end
          end)

        if kept == [] do
          {acc, seen}
        else
          {[Enum.reverse(kept) | acc], seen}
        end
      end)

    Enum.reverse(result)
  end
end

Day8Part1.main(System.argv())
