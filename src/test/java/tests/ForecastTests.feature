# language: es
Feature: Pruebas de Pronóstico del Tiempo

  @forecast @happy_path
  Scenario: Obtener pronóstico para coordenadas válidas
    * print '=== INICIO ESCENARIO: Pronóstico Coordenadas Válidas ==='
    * print 'Dado que tengo coordenadas válidas (Latitud: 4.6097, Longitud: -74.0817)'
    * print 'Cuando consumo el servicio de pronóstico'
    * print 'Entonces debo recibir el clima actual'
    * print 'Y las coordenadas devueltas deben ser numéricas'
    * print 'Y las coordenadas deben ser cercanas a las solicitadas (tolerancia 0.1)'
    
    * def latitude = 4.6097
    * def longitude = -74.0817
    * print 'Consultando clima para Lat:', latitude, 'Lon:', longitude
    
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)' }
    * print 'Respuesta completa:', result.response
    * match result.response.current_weather != null
    
    * match result.response.latitude == '#number'
    * match result.response.longitude == '#number'
    
    * assert Math.abs(result.response.latitude - latitude) < 0.1
    * assert Math.abs(result.response.longitude - longitude) < 0.1
    * print '=== FIN ESCENARIO: Pronóstico validado ==='

  @forecast @happy_path @show_weather
  Scenario: Mostrar detalles del clima consultado para coordenadas válidas
    * print '=== INICIO ESCENARIO: Mostrar Detalles del Clima ==='
    * print 'Dado que consulto el pronóstico para unas coordenadas conocidas'
    * print 'Cuando envío la solicitud al servicio de pronóstico'
    * print 'Entonces debo obtener los datos principales del clima actual'
    * print 'Y debo poder visualizar el clima consultado en los logs'

    * def latitude = 4.6097
    * def longitude = -74.0817
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)' }
    * print 'Respuesta recibida:', result.response
    * match result.response.current_weather != null
    * match result.response.current_weather.temperature == '#number'
    * match result.response.current_weather.windspeed == '#number'
    * print '>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>'
    * print 'CLIMA ACTUAL (Lat ' + latitude + ', Lon ' + longitude + '):'
    * print 'Temperatura: ' + result.response.current_weather.temperature + '°C'
    * print 'Viento: ' + result.response.current_weather.windspeed + ' km/h'
    * print '<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<'
    * print '=== FIN ESCENARIO: Detalles mostrados ==='

  @forecast @data_quality
  Scenario: Validar rangos de temperatura y velocidad del viento
    * print 'Dado que consulto el pronóstico actual para una ubicación conocida'
    * print 'Cuando obtengo la respuesta del servicio de pronóstico'
    * print 'Entonces la temperatura debe estar dentro de un rango razonable'
    * print 'Y la velocidad del viento también debe estar dentro de un rango razonable'

    * def latitude = 4.6097
    * def longitude = -74.0817
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)' }
    * print 'Validando datos de clima para lat=' + latitude + ', lon=' + longitude + ':', result.response.current_weather
    * match result.response.current_weather.temperature == '#number'
    * match result.response.current_weather.windspeed == '#number'
    * def temp = result.response.current_weather.temperature
    * def wind = result.response.current_weather.windspeed
    * assert temp > -100 && temp < 60
    * assert wind >= 0 && wind < 300

  @forecast @edge_case @boundary
  Scenario: Obtener pronóstico en coordenadas de límite de rango
    * print 'Dado que uso coordenadas en el límite permitido por la API'
    * print 'Cuando consumo el servicio de pronóstico con esas coordenadas'
    * print 'Entonces debo recibir un clima actual válido'

    * def latitude = 90.0
    * def longitude = 0.0
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)' }
    * print 'Resultado de la respuesta en límite de rango:', result.response
    * match result.response.current_weather != null

  @forecast @negative
  Scenario: Obtener pronóstico para latitud inválida
    * print 'Dado que tengo una latitud inválida (100.0)'
    * print 'Cuando consumo el servicio esperando un error 400'
    * print 'Entonces debo recibir un mensaje de error indicando rango inválido'

    * def latitude = 100.0
    * def longitude = -74.0817
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)', expectedStatus: 400 }
    * print 'Resultado de la respuesta de error:', result.response
    * match result.response.error == true
    * match result.response.reason contains 'Latitude must be in range'

  @forecast @negative
  Scenario: Obtener pronóstico para longitud inválida
    * print 'Dado que tengo una longitud inválida (200.0)'
    * print 'Cuando consumo el servicio esperando un error 400'
    * print 'Entonces debo recibir un mensaje de error indicando rango inválido'

    * def latitude = 4.6097
    * def longitude = 200.0
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)', expectedStatus: 400 }
    * print 'Resultado de la respuesta de error:', result.response
    * match result.response.error == true
    * match result.response.reason contains 'Longitude must be in range'
