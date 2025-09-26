defmodule Factorial do

  @moduledoc """
  Implementar una función recursiva que calcule el factorial de un número entero.
  Caso base: 0! = 1.Caso recursivo: n! = n * (n-1)!.
  Si el número es negativo, retornar un mensaje de error.
  """

  def main() do

    Factorial.factorial(5) |> IO.inspect(label: "5! = ")
    Factorial.factorial(3) |> IO.inspect(label: "3! = ")
    Factorial.factorial(0) |> IO.inspect(label: "0! = ")
    Factorial.factorial(-3)|> IO.inspect(label: "-3! = ")

  end

  def factorial(n) when n < 0, do:  { :error, "El número no puede ser negativo" }
  def factorial(0), do: 1
  def factorial(n) when is_integer(n), do: n * factorial(n - 1)
end

Factorial.main()
