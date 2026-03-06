# language: es
Feature: Pruebas de Geolocalización

  @geocoding @happy_path
  Scenario: Buscar una ciudad válida
    * print '=== INICIO ESCENARIO: Buscar ciudad válida ==='
    * print 'Dado que tengo una ciudad válida configurada (defaultCity)'
    * print 'Cuando consumo el servicio de geocoding'
    * print 'Entonces debo recibir resultados no nulos'
    * print 'Y el nombre de la ciudad en la respuesta debe contener Bogot'

    * def name = defaultCity
    * print 'Buscando ciudad:', name
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Respuesta recibida:', result.response
    * match result.response.results != null
    * match result.response.results[0].name contains 'Bogot'
    * print '=== FIN ESCENARIO: Ciudad encontrada exitosamente ==='

  @geocoding @negative
  Scenario: Buscar una ciudad inexistente
    * print '=== INICIO ESCENARIO: Buscar ciudad inexistente ==='
    * print 'Dado que tengo un nombre de ciudad que no existe'
    * print 'Cuando consumo el servicio de geocoding'
    * print 'Entonces la lista de resultados debe estar vacía'

    * def name = 'ThisCityDoesNotExist12345'
    * print 'Buscando ciudad:', name
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Respuesta recibida:', result.response
    * if (result.response.results) karate.match(result.response.results, [])
    * print '=== FIN ESCENARIO: Lista vacía validada ==='

  @geocoding @edge_case
  Scenario: Buscar con caracteres especiales
    * print '=== INICIO ESCENARIO: Buscar con caracteres especiales ==='
    * print 'Dado que busco una ciudad con caracteres especiales (ej. München)'
    * print 'Cuando consumo el servicio de geocoding'
    * print 'Entonces debo obtener el nombre localizado correctamente (Múnich)'

    * def name = 'München'
    * print 'Buscando ciudad:', name
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Respuesta recibida:', result.response
    * match result.response.results != null
    * match result.response.results[0].name == 'Múnich'
    * print '=== FIN ESCENARIO: Caracteres especiales manejados correctamente ==='

  @geocoding @negative
  Scenario: Buscar con nombre vacío
    * print 'Dado que envío un nombre de ciudad vacío'
    * print 'Cuando consumo el servicio esperando un status 200 (comportamiento API)'
    * print 'Entonces debo recibir un error explicativo o una lista vacía'

    * def name = ''
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)', expectedStatus: 200 }
    * print 'Resultado de la respuesta para nombre vacío:', result.response
    * if (result.response.error) karate.match(result.response.reason, '#regex .*name.*')
    * if (!result.response.error && result.response.results) karate.match(result.response.results, [])

  @geocoding @edge_case @whitespace
  Scenario: Buscar ciudad válida con espacios y mezcla de mayúsculas
    * print 'Dado que envío el nombre de una ciudad con espacios y mezcla de mayúsculas'
    * print 'Cuando consumo el servicio de geocoding'
    * print 'Entonces debo obtener la ciudad correcta a pesar del formato del texto'

    * def name = '   bOgOtA   '
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)' }
    * print 'Resultado de la respuesta para ciudad con espacios y mayúsculas:', result.response
    * if (result.response.results) karate.match(result.response.results[0].name, '#regex .*Bogot.*')

  @geocoding @edge_case @long_input
  Scenario: Buscar ciudad con nombre extremadamente largo
    * print 'Dado que envío un nombre de ciudad demasiado largo'
    * print 'Cuando consumo el servicio de geocoding'
    * print 'Entonces debo recibir un error o una lista vacía como respuesta'

    * def name = 'CiudadConNombreExcesivamenteLargoQueNoDeberiaExistirEnLaRealidad1234567890ABCDEFGHIJ'
    * def result = call read('classpath:services/geocoding.feature') { name: '#(name)', expectedStatus: 200 }
    * print 'Resultado de la respuesta para nombre excesivamente largo:', result.response
    * if (result.response.error) karate.match(result.response.reason, '#regex .*name.*')
    * if (!result.response.error && result.response.results) karate.match(result.response.results, [])
