Feature: PUT /pet - Update Pet Validations

  Background:
    * url baseUrl
    * configure headers = { Accept: 'application/json' }
    * def petData = read('../../data/pet-data.json')
    # NOTA DE DISEÑO: Esta API utiliza PUT sin Path Params (/pet/{id}). 
    # Se considera una mala práctica ya que el recurso no está identificado en la URI.
    # Asumimos que el servidor depende exclusivamente del "id" enviado dentro del JSON.

  # ============================================================
  # 1. PUT sobre mascota inexistente (Upsert)
  # ============================================================
  @pet @put @regression @upsert
  Scenario: Update non-existing pet with minimal body should create it
    * def petId = Math.floor(Math.random() * 100000)
    * def minimalPet = petData.minimal
    * set minimalPet.id = petId

    Given path '/pet'
    And request minimalPet
    When method PUT
    Then status 200
    And match response contains minimalPet
    And match response.photoUrls == []
    And match response.tags == []

  # ============================================================
  # 2. PUT sobre mascota creada (Full Body -> Modificar Nombre y Status)
  # ============================================================
  @pet @put @regression @update-full
  Scenario: Update status and name of a pet created with full body
    * def petId = Math.floor(Math.random() * 100000)
    * def initialFullPet = petData.full
    * set initialFullPet.id = petId

    * call read('../../helpers/pet-helper.feature@createPet') { pet: '#(initialFullPet)' }

    # Cuerpo para el PUT: Mismo ID y estructura, cambiando name y status
    * copy fullPutBody = initialFullPet
    * set fullPutBody.name = "Tobias"
    * set fullPutBody.status = "sold"
    * set fullPutBody.photoUrls = ["photuPut.jpg"]

    Given path '/pet'
    And request fullPutBody
    When method PUT
    Then status 200
    And match response == fullPutBody

  # ============================================================
  # 3. PUT sobre mascota minimal (Cambiar a Full Body)
  # ============================================================
  @pet @put @regression @minimal-to-full
  Scenario: Update minimal pet by upgrading it to full body
    * def petId = Math.floor(Math.random() * 100000)
    * def initialMinimal = petData.minimal
    * set initialMinimal.id = petId
    * call read('../../helpers/pet-helper.feature@createPet') { pet: '#(initialMinimal)' }

    * def fullUpdateBody = petData.update
    * set fullUpdateBody.id = petId

    Given path '/pet'
    And request fullUpdateBody
    When method PUT
    Then status 200
    And match response == fullUpdateBody