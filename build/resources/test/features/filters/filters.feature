@filters
Feature: pruebas de filtros

  Background:
    * url baseUrl

  @smoke @filter
  Scenario: buscar por titulo
    Given path '/products'
    And param title = 'Shirt'
    When method GET
    Then status 200
    And match response == '#[]'

  @filter
  Scenario: buscar por precio
    Given path '/products'
    And param price = 100
    When method GET
    Then status 200
    And match response == '#[]'

  @filter
  Scenario: rango de precios
    Given path '/products'
    And param price_min = 10
    And param price_max = 500
    When method GET
    Then status 200
    And match response == '#[]'

  @filter
  Scenario: filtro por categoria
    Given path '/categories'
    When method GET
    Then status 200
    * def catId = response[0].id

    Given path '/products'
    And param categoryId = catId
    When method GET
    Then status 200
    And match response == '#[]'

  @filter
  Scenario: probando limit y offset
    Given path '/products'
    And param limit = 3
    And param offset = 0
    When method GET
    Then status 200
    And match response == '#[]'
    And assert response.length <= 3

  @filter
  Scenario: offset muy grande
    Given path '/products'
    And param limit = 5
    And param offset = 500
    When method GET
    Then status 200
    And match response == '#[]'

  @filter
  Scenario: titulo y precio minimo a la vez
    Given path '/products'
    And param price_min = 1
    And param price_max = 9999
    When method GET
    Then status 200
    And match response == '#[]'

  @negative @filter
  Scenario: filtro con categoria que no existe
    Given path '/products'
    And param categoryId = 99999999
    When method GET
    Then status 200
    And assert response.length == 0

  @negative @filter
  Scenario: mandar limit 0
    Given path '/products'
    And param limit = 0
    When method GET
    Then status 200
    And match response == '#[]'
