Feature: Prueba de Integración de Clima (E2E)

  @e2e @smoke
  Scenario: Obtener pronóstico del tiempo para una ciudad específica (Flujo Completo)
    Dado que tengo una ciudad para consultar (defaultCity)
    Cuando busco las coordenadas de esa ciudad usando el servicio de Geocoding
    Y extraigo la latitud y longitud de la respuesta
    Y uso esas coordenadas para consultar el servicio de Pronóstico
    Entonces debo obtener el clima actual correctamente

    * def name = defaultCity
    * def geoResult = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * match geoResult.response.results != null
    * def lat = geoResult.response.results[0].latitude
    * def lon = geoResult.response.results[0].longitude
    * print 'Coordenadas encontradas para ' + name + ': ' + lat + ', ' + lon
    * def forecastResult = call read('classpath:services/forecast.feature') { latitude: '#(lat)', longitude: '#(lon)' }
    * match forecastResult.response.current_weather != null
    * print 'Clima actual en ' + name + ':', forecastResult.response.current_weather
