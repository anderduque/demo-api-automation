@ignore
Feature: Forecast Service (POM)

  Background:
    * url forecastBaseUrl

  Scenario: Get Forecast
    # Input: latitude (double), longitude (double), expectedStatus (int, optional - default 200)
    * def expectedStatus = karate.get('expectedStatus', 200)
    
    Given param latitude = latitude
    And param longitude = longitude
    And param current_weather = true
    When method get
    Then match responseStatus == expectedStatus
