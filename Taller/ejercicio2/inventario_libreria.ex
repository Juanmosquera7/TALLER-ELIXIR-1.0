defmodule InventarioLibreria do
  @moduledoc """
  Módulo para el control de inventario de una librería.
  """

  # Función que calcula el valor total del inventario (cantidad * precio unitario)
  def calcular_valor_total(cantidad, precio_unitario) do
    cantidad * precio_unitario
  end

  # Función para formatear el precio con separadores de miles
  def formatear_precio(precio) do
    precio
    |> :erlang.float_to_binary(decimals: 0)
    |> String.replace(~r/(\d)(?=(\d{3})+(?!\d))/, "\\1,")
  end
end 
