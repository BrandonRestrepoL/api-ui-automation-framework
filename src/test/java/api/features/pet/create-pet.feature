Feature: POST /pet - Create Pet Validations

    Background:
        * url baseUrl
        * path '/pet'
        * def petData = read('../../data/pet-data.json')
        * configure headers = { Accept: 'application/json' }
        * def petId = Math.floor(Math.random() * 100000)

    # ============================================================
    # 1. Body completo con ID explícito
    # ============================================================
    @pet @post @regression @create
    Scenario: Create pet with full body and explicit ID

        * def requestBody = petData.full
        * set requestBody.id = petId

        And request requestBody
        When method POST
        Then status 200
        And match header Content-Type contains 'application/json'
        And match response == requestBody

    # ============================================================
    # 2. Body sin ID
    # ============================================================
    @pet @post @regression @auto-id
    Scenario: Create pet without ID - system generates numeric ID

        * def requestBody = petData.full
        * remove requestBody.id

        And request requestBody
        When method POST
        Then status 200
        And match response.id == '#number'
        And match response contains requestBody

    # ============================================================
    # 3. Body mínimo
    # ============================================================
    @pet @post @smoke @minimal
    Scenario: Create pet with minimal required fields

        * def requestBody = petData.minimal
        * set requestBody.id = petId

        And request requestBody
        When method POST
        Then status 200
        And match response contains requestBody
        And match response.photoUrls == []
        And match response.tags == []