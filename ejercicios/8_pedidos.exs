defmodule Suma_pedidos do
  @moduledoc """
  Una tienda almacena sus pedidos en una lista de mapas con claves :producto y :cantidad.
  Implementar una función recursiva que calcule la cantidad total de productos pedidos.
  """
  def main() do
    pedidos = [
      %{producto: "Manzanas", cantidad: 10},
      %{producto: "Naranjas", cantidad: 5},
      %{producto: "Plátanos", cantidad: 7}
    ]

    Suma_pedidos.total_cantidad(pedidos) |> IO.inspect(label: "Cantidad total de productos pedidos: ")
    Suma_pedidos.total_cantidad([]) |> IO.inspect(label: "Cantidad total de productos pedidos: ")
    Suma_pedidos.total_cantidad([%{producto: "Uvas", cantidad: 12}]) |> IO.inspect(label: "Cantidad total de productos pedidos: ")
  end

  def total_cantidad([]), do: 0
  def total_cantidad([%{producto: _p, cantidad: cant} | tail]), do: cant + total_cantidad(tail)

end
Suma_pedidos.main()
