Feature: Pruebas de Pronóstico del Tiempo

  @forecast @happy_path
  Scenario: Obtener pronóstico para coordenadas válidas
    Dado que tengo coordenadas válidas (Latitud: 4.6097, Longitud: -74.0817)
    Cuando consumo el servicio de pronóstico
    Entonces debo recibir el clima actual
    Y las coordenadas devueltas deben ser numéricas
    Y las coordenadas deben ser cercanas a las solicitadas (tolerancia 0.1)
    * def latitude = 4.6097
    * def longitude = -74.0817
   
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)' }
     
    * match result.response.current_weather != null
     
    * match result.response.latitude == '#number'
    * match result.response.longitude == '#number'
    
    * assert Math.abs(result.response.latitude - latitude) < 0.1
    * assert Math.abs(result.response.longitude - longitude) < 0.1

  @forecast @negative
  Scenario: Obtener pronóstico para latitud inválida
    Dado que tengo una latitud inválida (100.0)
    Cuando consumo el servicio esperando un error 400
    Entonces debo recibir un mensaje de error indicando rango inválido

    * def latitude = 100.0
    * def longitude = -74.0817
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)', expectedStatus: 400 }
    * match result.response.error == true
    * match result.response.reason contains 'Latitude must be in range'

  @forecast @negative
  Scenario: Obtener pronóstico para longitud inválida
    Dado que tengo una longitud inválida (200.0)
    Cuando consumo el servicio esperando un error 400
    Entonces debo recibir un mensaje de error indicando rango inválido

    * def latitude = 4.6097
    * def longitude = 200.0
    * def result = call read('classpath:services/forecast.feature') { latitude: '#(latitude)', longitude: '#(longitude)', expectedStatus: 400 }
    * match result.response.error == true
    * match result.response.reason contains 'Longitude must be in range'
