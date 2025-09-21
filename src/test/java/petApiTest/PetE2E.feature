@E2EFeature
Feature: Flujo E2E de mascota (Consultar, Crear, Actualizar y Eliminar)

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Content-Type: 'application/json', Accept: 'application/json', api_key: 'special-key' }

  Scenario: CRUD completo de mascota
    # Consultar pets disponibles
    Given path 'pet', 'findByStatus'
    And param status = 'available'
    When method get
    Then status 200
    * print 'Pets disponibles:', response.length

    # Crear mascota con nombre Max
    Given path 'pet'
    And request
      """
      {
        "id": 1,
        "category": { "id": 0, "name": "doggie" },
        "name": "Max",
        "photoUrls": [ "https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg" ],
        "tags": [ { "id": 0, "name": "beagle" } ],
        "status": "available"
      }
      """
    When method post
    Then status 200
    * def petId = response.id
    * print 'Mascota creada con ID:', petId

    # Consultar mascota creada con nombre Max
    Given path 'pet', petId
    When method get
    Then status 200
    And match response.id == petId
    And match response.name == 'Max'

    # Actualizar nombre de mascota a Rocky
    Given path 'pet'
    And request
      """
      {
    "id": #(petId),
    "category": { "id": 0, "name": "doggie" },
    "name": "Rocky",
    "photoUrls": [ "https://cdn.britannica.com/16/234216-050-C66F8665/beagle-hound-dog.jpg" ],
    "tags": [ { "id": 0, "name": "beagle" } ],
    "status": "sold"
    }
    """
    When method put
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky'

    # Consultar mascota actualizada con el nombre Rocky
    Given path 'pet', petId
    When method get
    Then status 200
    And match response.id == petId
    And match response.name == 'Rocky'

    # Eliminar la mascota
    Given path 'pet', petId
    When method delete
    Then status 200
