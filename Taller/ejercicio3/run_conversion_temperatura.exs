Code.require_file("conversion_temperatura.ex", __DIR__)
Code.require_file("../util-try.exs", __DIR__)

# Pedir datos al usuario usando las funciones de UtilTest
nombre = UtilTest.input("Ingrese su nombre: ", :string)
temperatura_celsius = UtilTest.input("Ingrese la temperatura en °C: ", :float)

# Convertir la temperatura
temperatura_fahrenheit = ConversionTemperatura.celsius_a_fahrenheit(temperatura_celsius)
temperatura_kelvin = ConversionTemperatura.celsius_a_kelvin(temperatura_celsius)

# Mostrar resultado
UtilTest.show_message(:info, """
#{nombre}, la temperatura es:
- #{ConversionTemperatura.formatear_temperatura(temperatura_fahrenheit)} °F
- #{ConversionTemperatura.formatear_temperatura(temperatura_kelvin)} K
""")