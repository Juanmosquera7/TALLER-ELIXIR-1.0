defmodule ConversionTemperatura do
  @moduledoc """
  Módulo para convertir temperaturas entre Celsius, Fahrenheit y Kelvin.
  """

  # Función que convierte de Celsius a Fahrenheit
  def celsius_a_fahrenheit(celsius) do
    (celsius * 9 / 5) + 32
  end

  # Función que convierte de Celsius a Kelvin
  def celsius_a_kelvin(celsius) do
    celsius + 273.15
  end

  # Función para formatear el resultado con 1 decimal de precisión
  def formatear_temperatura(valor) do
    :erlang.float_to_binary(valor, decimals: 1)
  end
end