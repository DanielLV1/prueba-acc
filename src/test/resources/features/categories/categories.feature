@categories
Feature: pruebas de categorias

  Background:
    * url baseUrl
    * def categorySchema = read('classpath:schemas/category-schema.json')
    * def categoryData = read('classpath:data/category.json')

  @smoke @get
  Scenario: listar todas las categorias y ver que sea un array
    Given path '/categories'
    When method GET
    Then status 200
    And match response == '#[]'
    And assert response.length > 0
    And match response[0].id == '#number'
    And match response[0].name == '#string'
    And match response[0].image == '#string'

  @get
  Scenario: buscar categoria por id y validar su schema
    Given path '/categories'
    When method GET
    Then status 200
    * def catId = response[0].id

    Given path '/categories/' + catId
    When method GET
    Then status 200
    And match response == categorySchema
    And match response.id == catId
    And match response.name == '#string'

  @get
  Scenario: validar que el content type sea application json
    Given path '/categories'
    When method GET
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'

  @get
  Scenario: ver productos de una categoria puntual
    Given path '/categories'
    When method GET
    Then status 200
    * def catId = response[0].id

    Given path '/categories/' + catId + '/products'
    When method GET
    Then status 200
    And match response == '#[]'

  @post
  Scenario: crear categoria con nombre unico
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueName = 'Cat QA ' + ts
    * def payload = { name: '#(uniqueName)', image: 'https://placeimg.com/640/480/cats' }
    Given path '/categories'
    And request payload
    When method POST
    Then status 201
    And match response == categorySchema
    And match response.name == uniqueName
    And match response.id == '#number'
    * def createdCategoryId = response.id

  @put
  Scenario: actualizar categoria creada dinamicamente
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueName = 'Cat Put ' + ts
    * def payload = { name: '#(uniqueName)', image: 'https://placeimg.com/640/480/cats' }
    Given path '/categories'
    And request payload
    When method POST
    Then status 201
    * def categoryId = response.id

    * def updatedName = 'Cat Upd ' + ts
    Given path '/categories/' + categoryId
    And request { name: '#(updatedName)', image: 'https://placeimg.com/640/480/cats' }
    When method PUT
    Then status 200
    And match response.id == categoryId
    And match response.name == updatedName

  @delete
  Scenario: borrar categoria nueva
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueName = 'Cat Del ' + ts
    * def payload = { name: '#(uniqueName)', image: 'https://placeimg.com/640/480/cats' }
    Given path '/categories'
    And request payload
    When method POST
    Then status 201
    * def categoryId = response.id

    Given path '/categories/' + categoryId
    When method DELETE
    Then status 200

  @negative
  Scenario: error al pedir categoria que no existe
    Given path '/categories/99999999'
    When method GET
    Then status 400

  @negative
  Scenario: error 500 si mando post sin body a categorias
    Given path '/categories'
    And request {}
    When method POST
    Then status 500
