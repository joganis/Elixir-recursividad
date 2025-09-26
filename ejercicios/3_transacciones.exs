defmodule Transacciones do

  @moduledoc """
  Dada una lista de transacciones representadas como enteros (positivos = ingresos, negativos = gastos),
  implementar una función recursiva que calcule el balance final.
  """
  def main() do
    Transacciones.balance([100, -50, 200, -30, -20]) |> IO.inspect(label: "Balance final: ")
    Transacciones.balance([-100, -50, -200]) |> IO.inspect(label: "Balance final: ")
    Transacciones.balance([300, 150, 50]) |> IO.inspect(label: "Balance final: ")

  end

  def balance([]), do: 0
  def balance([head | tail]), do: head + balance(tail)
end
