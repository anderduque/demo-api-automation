# language: es
Feature: Prueba de Integración de Clima (E2E)

  @e2e @smoke
  Scenario: Obtener pronóstico del tiempo para una ciudad específica (Flujo Completo)
    * print '=== INICIO ESCENARIO E2E: Flujo Completo Ciudad -> Clima ==='
    * print 'Dado que tengo una ciudad para consultar (defaultCity)'
    * print 'Cuando busco las coordenadas de esa ciudad usando el servicio de Geocoding'
    * print 'Y extraigo la latitud y longitud de la respuesta'
    * print 'Y uso esas coordenadas para consultar el servicio de Pronóstico'
    * print 'Entonces debo obtener el clima actual correctamente'

    * def name = defaultCity
    * print 'Paso 1: Buscando coordenadas para:', name
    * def geoResult = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * match geoResult.response.results != null
    
    * def lat = geoResult.response.results[0].latitude
    * def lon = geoResult.response.results[0].longitude
    * print 'Coordenadas encontradas: Lat=' + lat + ', Lon=' + lon
    
    * print 'Paso 2: Consultando clima para las coordenadas obtenidas...'
    * def forecastResult = call read('classpath:services/forecast.feature') { latitude: '#(lat)', longitude: '#(lon)' }
    * match forecastResult.response.current_weather != null
    
    * print '>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>'
    * print 'REPORTE FINAL E2E para ' + name + ':'
    * print 'Temperatura Actual: ' + forecastResult.response.current_weather.temperature + '°C'
    * print 'Viento: ' + forecastResult.response.current_weather.windspeed + ' km/h'
    * print '<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<'
    * print '=== FIN ESCENARIO E2E ==='
