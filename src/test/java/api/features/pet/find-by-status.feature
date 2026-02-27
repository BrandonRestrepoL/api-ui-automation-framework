Feature: GET /pet/findByStatus - Filter Pet Validations

  Background:
    * url baseUrl
    * configure headers = { Accept: 'application/json' }
    * def petData = read('../../data/pet-data.json')
    * def petId = Math.floor(Math.random() * 100000)

  # ============================================================
  # 1. GET por status y verificar presencia de ID y Nombre
  # ============================================================
  @pet @get @filter @regression
  Scenario: Find pet by status and verify it exists in the list
    * def statusToSearch = 'sold'
    * def petName = 'Tobias'
    * def requestBody = petData.minimal
    * set requestBody.id = petId
    * set requestBody.name = petName
    * set requestBody.status = statusToSearch
    * call read('classpath:api/helpers/pet-helper.feature') { pet: '#(requestBody)' }

    Given path '/pet/findByStatus'
    And param status = statusToSearch
    When method GET
    Then status 200
    And match response[*].id contains petId
    
    # Filtrar de la lista el objeto que tiene nuestro ID y validar su nombre
    * def actualPet = karate.filter(response, function(x){ return x.id == petId })[0]
    And match actualPet.name == petName
    And match actualPet.status == statusToSearch

  # ============================================================
  # 2. GET con status inexistente (Lista vacía)
  # ============================================================
  @pet @get @filter @negative
  Scenario: Find pets by non-existing status should return empty list
    
    Given path '/pet/findByStatus'
    And param status = 'otherStatus'
    When method GET
    Then status 200
    And match response == []
    And match karate.sizeOf(response) == 0