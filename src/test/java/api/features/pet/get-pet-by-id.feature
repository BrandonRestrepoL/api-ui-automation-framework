Feature: GET /pet/{petId} - Retrieve Pet Validations

  Background:
    * url baseUrl
    * def petData = read('../../data/pet-data.json')
    * configure headers = { Accept: 'application/json' }
  # ============================================================
  # 1. GET con ID inexistente
  # ============================================================
  @pet @get @negative @regression
  Scenario: Get pet with non-existing ID

    * def nonExistingId = 999999999

    Given path '/pet', nonExistingId
    When method GET
    Then status 404

    And match header Content-Type contains 'application/json'
    And match response ==
      """
      {
      code: 1,
      type: 'error',
      message: 'Pet not found'
      }
      """

  # ============================================================
  # 2. GET usando POST minimal (id, name, status)
  # ============================================================

  @pet @get @positive @minimal @regression
  Scenario: Get pet created with minimal body

    * def petId = Math.floor(Math.random() * 100000)

    * def minimalPet = petData.minimal
    * set minimalPet.id = petId

    * def created = call read('../../helpers/pet-helper.feature@createPet') { pet: '#(minimalPet)' }

    Given path '/pet', created.response.id
    When method GET
    Then status 200
    And match response.name == minimalPet.name
    And match response.status == minimalPet.status

  # ============================================================
  # 3. GET usando POST full body
  # ============================================================
  @pet @get @positive @full @regression
  Scenario: Get pet created with full body

    * def petId = Math.floor(Math.random() * 100000)

    * def fullPet = petData.full
    * set fullPet.id = petId

    * def created = call read('../../helpers/pet-helper.feature@createPet') { pet: '#(fullPet)' }

    Given path '/pet', created.response.id
    When method GET
    Then status 200
    And match response == fullPet