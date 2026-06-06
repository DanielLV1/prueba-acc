@products
Feature: pruebas de productos

  Background:
    * url baseUrl
    * def productSchema = read('classpath:schemas/product-schema.json')
    * def productData = read('classpath:data/product.json')

  @smoke @get
  Scenario: listar productos
    Given path '/products'
    When method GET
    Then status 200
    And match response == '#[]'
    And assert response.length > 0
    And match response[0].id == '#number'
    And match response[0].title == '#string'
    And match response[0].price == '#number'
    And match response[0].category == '#object'
    And match response[0].images == '#array'

  @get
  Scenario: obtener producto por id
    Given path '/products'
    When method GET
    Then status 200
    * def firstProductId = response[0].id

    Given path '/products/' + firstProductId
    When method GET
    Then status 200
    And match response == productSchema
    And match response.id == firstProductId
    And match response.title == '#string'
    And match response.price == '#number'
    And match response.category.id == '#number'
    And match response.category.name == '#string'

  @get
  Scenario: paginacion de productos
    Given path '/products'
    And param limit = 5
    And param offset = 0
    When method GET
    Then status 200
    And match response == '#[]'
    And assert response.length <= 5

  @get
  Scenario: content type json en productos
    Given path '/products'
    When method GET
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'

  @post
  Scenario: crear producto
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueTitle = 'Prod QA ' + ts
    * def payload = { title: '#(uniqueTitle)', price: 99, description: 'producto de prueba', categoryId: 1, images: ['https://placeimg.com/640/480/tech'] }
    Given path '/products'
    And request payload
    When method POST
    Then status 201
    And match response == productSchema
    And match response.title == uniqueTitle
    And match response.price == 99
    And match response.id == '#number'
    * def createdProductId = response.id

  @put
  Scenario: actualizar producto
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueTitle = 'Prod Put ' + ts
    * def payload = { title: '#(uniqueTitle)', price: 55, description: 'creado para actualizar', categoryId: 1, images: ['https://placeimg.com/640/480/tech'] }
    Given path '/products'
    And request payload
    When method POST
    Then status 201
    * def productId = response.id

    * def updatedTitle = 'Prod Upd ' + ts
    * def updatePayload = { title: '#(updatedTitle)', price: 150, description: 'desc actualizada', categoryId: 1, images: ['https://placeimg.com/640/480/tech'] }
    Given path '/products/' + productId
    And request updatePayload
    When method PUT
    Then status 200
    And match response.id == productId
    And match response.title == updatedTitle
    And match response.price == 150

  @delete
  Scenario: eliminar producto
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueTitle = 'Prod Del ' + ts
    * def payload = { title: '#(uniqueTitle)', price: 10, description: 'borrar este', categoryId: 1, images: ['https://placeimg.com/640/480/tech'] }
    Given path '/products'
    And request payload
    When method POST
    Then status 201
    * def productId = response.id

    Given path '/products/' + productId
    When method DELETE
    Then status 200

    Given path '/products/' + productId
    When method GET
    Then status 400

  @negative
  Scenario: pedir producto con id que no existe
    Given path '/products/99999999'
    When method GET
    Then status 400

  @negative
  Scenario: crear producto sin datos da 500
    Given path '/products'
    And request { "price": 50 }
    When method POST
    Then status 500

  @negative
  Scenario: actualizar producto que no existe
    Given path '/products/99999999'
    And request { title: 'No existe', price: 10 }
    When method PUT
    Then status 400
