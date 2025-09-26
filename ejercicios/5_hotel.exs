defmodule Reservas do

  """
  Un hotel guarda las reservas en una lista de mapas con claves :cliente y :dias.
  Implementar una función recursiva que calcule el total de días reservados.
  """

  def main() do
    reservas = [
      %{cliente: "Alice", dias: 3},
      %{cliente: "Bob", dias: 5},
      %{cliente: "Charlie", dias: 2}
    ]

    Reservas.total_dias(reservas) |> IO.inspect(label: "Total de días reservados: ")
    Reservas.total_dias([]) |> IO.inspect(label: "Total de días reservados: ")
    Reservas.total_dias([%{cliente: "David", dias: 4}]) |> IO.inspect(label: "Total de días reservados: ")
  end

  def total_dias([]), do: 0
  def total_dias([%{cliente: _c, dias: dia} | tail]), do: dia + total_dias(tail)

end

Reservas.main()
