defmodule RutasObjetivo do
  @moduledoc """
  Devolver todas las rutas desde la raíz hasta hojas cuya suma de valores
  sea igual al objetivo.
  """

  def main() do
    arbol = %{
      value: 5,
      left: %{
        value: 4,
        left: %{
          value: 11,
          left: %{value: 7, left: nil, right: nil},
          right: %{value: 2, left: nil, right: nil}
        },
        right: nil
      },
      right: %{
        value: 8,
        left: %{value: 13, left: nil, right: nil},
        right: %{
          value: 4,
          left: %{value: 5, left: nil, right: nil},
          right: %{value: 1, left: nil, right: nil}
        }
      }
    }

    objetivo = 22
    RutasObjetivo.rutas_con_objetivo(arbol, objetivo) |> IO.inspect(label: "Rutas con suma igual a #{objetivo}: ")

    objetivo2 = 26
    RutasObjetivo.rutas_con_objetivo(arbol, objetivo2) |> IO.inspect(label: "Rutas con suma igual a #{objetivo2}: ")

    objetivo3 = 18
    RutasObjetivo.rutas_con_objetivo(arbol, objetivo3) |> IO.inspect(label: "Rutas con suma igual a #{objetivo3}: ")

    objetivo4 = 100
    RutasObjetivo.rutas_con_objetivo(arbol, objetivo4) |> IO.inspect(label: "Rutas con suma igual a #{objetivo4}: ")
  end

  def rutas_con_objetivo(arbol, objetivo) do
    rutas_con_objetivo(arbol, objetivo, [], [])
  end

  defp rutas_con_objetivo(nil, _objetivo, _ruta_actual, rutas), do: rutas

  defp rutas_con_objetivo(%{value: value, left: nil, right: nil}, objetivo, ruta_actual, rutas) do
    nueva_ruta = [value | ruta_actual] |> Enum.reverse()
    if Enum.sum(nueva_ruta) == objetivo do
      [nueva_ruta | rutas]
    else
      rutas
    end
  end

  defp rutas_con_objetivo(%{value: value, left: left, right: right}, objetivo, ruta_actual, rutas) do
    nueva_ruta = [value | ruta_actual]
    rutas_izquierda = rutas_con_objetivo(left, objetivo, nueva_ruta, rutas)
    rutas_derecha = rutas_con_objetivo(right, objetivo, nueva_ruta, rutas_izquierda)
    rutas_derecha
  end
end

RutasObjetivo.main()
