defmodule Encontrar_elemento do

  @moduledoc """
  Crear una función recursiva que, dado un elemento y una lista,
  determine si el elemento está presente (true) o no (false).
  """

  def main() do

    buscar?(3, [1, 2, 3, 4, 5]) |> IO.inspect(label: "¿El elemento }está en la lista? ")
    buscar?(:a, [:b, :c, :d]) |> IO.inspect(label: "¿El elemento está en la lista? ")
    buscar?(:x, [:a, :b, :c]) |> IO.inspect(label: "¿El elemento está en la lista? ")
    buscar?(10, []) |> IO.inspect(label: "¿El elemento está en la lista? ")

  end

  def buscar?(_elem, []), do: :false
  def buscar?(elem, [elem | _tail]), do: :true
  def buscar?(elem, [_head | tail]), do: buscar?(elem, tail)
end

Encontrar_elemento.main()
