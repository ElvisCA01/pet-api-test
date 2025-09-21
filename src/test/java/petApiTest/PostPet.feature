Feature: Crear una mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Content-Type: 'application/json', Accept: 'application/json' }

  Scenario: Crear mascota Max
    Given path 'pet'
    And request
      """
      {
        "id": 1,
        "category": {
          "id": 0,
          "name": "doggie"
        },
        "name": "Max",
        "photoUrls": [
          "https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg"
        ],
        "tags": [
          {
            "id": 0,
            "name": "beagle"
          }
        ],
        "status": "available"
      }
      """
    When method post
    Then status 200
    And match response.name == 'Max'
    And match response.status == 'available'
    * def petid = response.id

