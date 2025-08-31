 Code.require_file("consumo_combustible.ex", __DIR__)
 Code.require_file("../util-try.exs", __DIR__)

# Pedir datos al usuario usando las funciones de UtilTest
nombre = UtilTest.input("Ingrese el nombre del conductor: ", :string)
distancia = UtilTest.input("Ingrese la distancia recorrida en kilómetros: ", :float)
litros = UtilTest.input("Ingrese la cantidad de combustible consumido en litros: ", :float)

# Calcular el rendimiento
rendimiento = ConsumoCombustible.calcular_rendimiento(distancia, litros)

# Mostrar resultado
UtilTest.show_message(:info, """
Conductor: #{nombre}

Distancia: #{distancia} km
Combustible: #{litros} L
Rendimiento: #{ConsumoCombustible.formatear(rendimiento)} km/L
""")

