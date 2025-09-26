defmodule Potencia do
  @moduledoc """
   Implementar una función recursiva que calcule la potencia de un número base^exponente.
  """

  def main() do

    Potencia.potencia(2, 3) |> IO.inspect(label: "2^3 = ")
    Potencia.potencia(5, 0) |> IO.inspect(label: "5^0 = ")
    Potencia.potencia(3, 4) |> IO.inspect(label: "3^4 = ")
    Potencia.potencia(2, -2) |> IO.inspect(label: "2^-2 = ")

  end


  def potencia(_base, 0), do: 1
  def potencia(base, exp) when exp < 0, do: 1 / potencia(base, -exp)
  def potencia(base, exp) when exp > 0, do: base * potencia(base, exp - 1)

end

Potencia.main()
