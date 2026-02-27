@e2e @regression
Feature: End-to-End Pet Lifecycle - Creation, Retrieval and Update

  Background:
    * url baseUrl
    * configure headers = { Accept: 'application/json' }
    * def petData = read('../../data/pet-data.json')
    * def petId = Math.floor(Math.random() * 100000)

  Scenario: Full lifecycle: Create -> Get -> Update -> Filter by Status

    # ============================================================
    # --- PASO 1: Crear Mascota (Full Body) ---
    # ============================================================
    * def initialBody = petData.full
    * set initialBody.id = petId

    * def createCall = call read('../../helpers/pet-helper.feature@createPet') { pet: '#(initialBody)' }
    * match createCall.responseStatus == 200

    # ============================================================
    # --- PASO 2: Buscar Mascota por ID ---
    # ============================================================
    Given path '/pet', petId
    When method GET
    Then status 200
    And match response == initialBody

    # ============================================================
    # --- PASO 3: Modificar Mascota (Update) ---
    # ============================================================
    * def updateBody = petData.update
    * set updateBody.id = petId

    * def updateCall = call read('../../helpers/pet-helper.feature@updatePet') { pet: '#(updateBody)', apiUrl: '#(baseUrl)' }
    * match updateCall.responseStatus == 200
    And match updateCall.response.name == "Sakura"

    # ============================================================
    # --- PASO 4: Buscar por Status y validar persistencia ---
    # ============================================================
    Given path '/pet/findByStatus'
    And param status = 'sold'
    When method GET
    Then status 200

    And match response[*].id contains petId

    * def updatedPet = karate.filter(response, function(x){ return x.id == petId })[0]
    And match updatedPet.name == "Sakura"
    And match updatedPet.status == "sold"
    And match updatedPet.photoUrls contains "pictureUpdate.jpg"
    And match updatedPet.category.name == "Perro"