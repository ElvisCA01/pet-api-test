Feature: Eliminar mascota

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', api_key: 'special-key' }

  Scenario: Eliminar mascota creada
    * def crear = call read('PostPet.feature')
    * def petId = crear.petid
    * print 'Eliminando mascota con ID:', petId

    Given path 'pet', petId
    When method delete
    Then status 200
