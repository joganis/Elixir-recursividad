defmodule Contar_lista do

  @moduledoc """
  Diseñar una función recursiva que cuente cuántos elementos tiene una lista.
  """
   def main() do

    Contar_lista.contar([1, 2, 3, 4, 5]) |> IO.inspect(label: "Cantidad de elementos en la lista: ")
    Contar_lista.contar([]) |> IO.inspect(label: "Cantidad de elementos en la lista: ")
    Contar_lista.contar([:a, :b, :c]) |> IO.inspect(label: "Cantidad de elementos en la lista: ")

   end

   def contar([]), do: 0
   def contar([_head | tail]), do: 1 + contar(tail)
end

Contar_lista.main()
