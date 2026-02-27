Feature: Pet helper functions

    Background:
        * url baseUrl

    @createPet
    Scenario: create minimal pet
        Given path '/pet'
        And request pet
        When method POST
        Then status 200

    @updatePet
    Scenario: update minimal pet
        Given path '/pet'
        And request pet
        When method PUT
        Then status 200