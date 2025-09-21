Feature: Actualizar mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Content-Type: 'application/json', Accept: 'application/json' }

  Scenario: Actualizar mascota a Rocky
    * def crear = call read('PostPet.feature')
    * def petId = crear.petid
    * print 'Usando el ID:', petId

    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
        "category": {
          "id": 0,
          "name": "doggie"
        },
        "name": "Rocky",
        "photoUrls": [
          "https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg"
        ],
        "tags": [
          {
            "id": 0,
            "name": "beagle"
          }
        ],
        "status": "sold"
      }
      """
    When method put
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky'
