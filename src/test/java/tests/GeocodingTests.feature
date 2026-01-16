Feature: Pruebas de Geolocalización

  @geocoding @happy_path
  Scenario: Buscar una ciudad válida
  Dado que tengo una ciudad válida configurada (defaultCity)
  Cuando consumo el servicio de geocoding
  Entonces debo recibir resultados no nulos
  Y el nombre de la ciudad en la respuesta debe contener 'Bogot'

    * def name = defaultCity
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Resultado de la respuesta:', result.response
    * match result.response.results != null
    * match result.response.results[0].name contains 'Bogot'

  @geocoding @negative
  Scenario: Buscar una ciudad inexistente
  Dado que tengo un nombre de ciudad que no existe
  Cuando consumo el servicio de geocoding
  Entonces la lista de resultados debe estar vacía

    * def name = 'ThisCityDoesNotExist12345'
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Resultado de la respuesta para ciudad inexistente:', result.response
    * match result.response.results != null
    * if (result.response.results) karate.match(result.response.results, [])

  @geocoding @edge_case
  Scenario: Buscar con caracteres especiales
  Dado que busco una ciudad con caracteres especiales (ej. München)
  Cuando consumo el servicio de geocoding
  Entonces debo obtener el nombre localizado correctamente (Múnich)

    * def name = 'München'
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Resultado de la respuesta para ciudad con caracteres especiales:', result.response
    * match result.response.results != null
    * match result.response.results[0].name == 'Múnich'

  @geocoding @negative
  Scenario: Buscar con nombre vacío
  Dado que envío un nombre de ciudad vacío
  Cuando consumo el servicio esperando un status 200 (comportamiento API)
  Entonces debo recibir un error explicativo o una lista vacía

    * def name = ''
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)', expectedStatus: 200 }
    * print 'Resultado de la respuesta para nombre vacío:', result.response
    * if (result.response.error) karate.match(result.response.reason, '#regex .*name.*')
    * if (!result.response.error && result.response.results) karate.match(result.response.results, [])

  @geocoding @edge_case @whitespace
  Scenario: Buscar ciudad válida con espacios y mezcla de mayúsculas
  Dado que envío el nombre de una ciudad con espacios y mezcla de mayúsculas
  Cuando consumo el servicio de geocoding
  Entonces debo obtener la ciudad correcta a pesar del formato del texto

    * def name = '   bOgOtA   '
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Resultado de la respuesta para ciudad con espacios y mayúsculas:', result.response
    * if (result.response.results) karate.match(result.response.results[0].name, '#regex .*Bogot.*')

  @geocoding @edge_case @long_input
  Scenario: Buscar ciudad con nombre extremadamente largo
  Dado que envío un nombre de ciudad demasiado largo
  Cuando consumo el servicio de geocoding
  Entonces debo recibir un error o una lista vacía como respuesta

    * def name = 'CiudadConNombreExcesivamenteLargoQueNoDeberiaExistirEnLaRealidad1234567890ABCDEFGHIJ'
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)', expectedStatus: 200 }
    * print 'Resultado de la respuesta para nombre excesivamente largo:', result.response
    * if (result.response.error) karate.match(result.response.reason, '#regex .*name.*')
    * if (!result.response.error && result.response.results) karate.match(result.response.results, [])
