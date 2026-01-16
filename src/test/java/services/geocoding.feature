@ignore
Feature: Geocoding Service (POM)

  Background:
    * url geocodingBaseUrl

  Scenario: Search City
    # Input: name (string), expectedStatus (int, optional - default 200)
    * def expectedStatus = karate.get('expectedStatus', 200)
    
    Given param name = name
    And param count = 1
    And param language = 'es'
    And param format = 'json'
    When method get
    Then match responseStatus == expectedStatus
