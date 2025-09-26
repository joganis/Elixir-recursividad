defmodule Suma_pares do

 @moduledoc """
   Crear una función recursiva que sume únicamente los números pares de una lista de enteros.
  """

  def main() do
    Suma_pares.sumar_pares([1, 2, 3, 4, 5, 6]) |> IO.inspect(label: "Suma de números pares: ")
    Suma_pares.sumar_pares([10, 15, 20, 25]) |> IO.inspect(label: "Suma de números pares: ")
    Suma_pares.sumar_pares([1, 3, 5]) |> IO.inspect(label: "Suma de números pares: ")
    Suma_pares.sumar_pares([]) |> IO.inspect(label: "Suma de números pares: ")
  end

  def sumar_pares([]), do: 0
  def sumar_pares([head | tail]) when rem(head, 2) == 0, do: head + sumar_pares(tail)
  def sumar_pares([_head | tail]), do: sumar_pares(tail)  # si nose maneja me da error por impares


end

Suma_pares.main()
