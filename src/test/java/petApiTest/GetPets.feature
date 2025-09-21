Feature: Obtener pets por estado

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json' }
  Scenario:
    Given path 'pet', 'findByStatus'
    And param status = 'available'
    When method get
    Then status 200
