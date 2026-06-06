@users
Feature: pruebas de usuarios

  Background:
    * url baseUrl
    * def userSchema = read('classpath:schemas/user-schema.json')
    * def userData = read('classpath:data/user.json')

  @smoke @get
  Scenario: listar usuarios
    Given path '/users'
    When method GET
    Then status 200
    And match response == '#[]'
    And assert response.length > 0
    And match response[0].id == '#number'
    And match response[0].email == '#string'
    And match response[0].name == '#string'
    And match response[0].role == '#string'

  @get
  Scenario: buscar usuario por id
    Given path '/users/1'
    When method GET
    Then status 200
    And match response == userSchema
    And match response.id == 1
    And match response.email == '#string'
    And match response.name == '#string'

  @get
  Scenario: revisar campos en la lista de usuarios
    Given path '/users'
    When method GET
    Then status 200
    And match response == '#[]'
    And match each response contains { id: '#number', email: '#string', name: '#string', role: '#string' }

  @get
  Scenario: content type json en usuarios
    Given path '/users'
    When method GET
    Then status 200
    And match responseHeaders['Content-Type'][0] contains 'application/json'

  @post
  Scenario: crear usuario con correo dinamico
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueEmail = 'qa' + ts + '@testmail.com'
    * def newUser = { name: 'Pepe QA', email: '#(uniqueEmail)', password: 'Password123', avatar: 'https://placeimg.com/640/480/people' }
    Given path '/users'
    And request newUser
    When method POST
    Then status 201
    And match response == userSchema
    And match response.email == uniqueEmail
    And match response.name == 'Pepe QA'
    And match response.id == '#number'

  @put
  Scenario: actualizar datos de un usuario
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueEmail = 'put' + ts + '@testmail.com'
    * def newUser = { name: 'User 1', email: '#(uniqueEmail)', password: 'Password123', avatar: 'https://placeimg.com/640/480/people' }
    Given path '/users'
    And request newUser
    When method POST
    Then status 201
    * def userId = response.id

    Given path '/users/' + userId
    And request { name: 'Juan Actualizado' }
    When method PUT
    Then status 200
    And match response.id == userId
    And match response.name == 'Juan Actualizado'

  @delete
  Scenario: borrar usuario
    * def ts = java.lang.System.currentTimeMillis()
    * def uniqueEmail = 'del' + ts + '@testmail.com'
    * def newUser = { name: 'Para borrar', email: '#(uniqueEmail)', password: 'Password123', avatar: 'https://placeimg.com/640/480/people' }
    Given path '/users'
    And request newUser
    When method POST
    Then status 201
    * def userId = response.id

    Given path '/users/' + userId
    When method DELETE
    Then status 200

  @negative
  Scenario: pedir usuario inexistente
    Given path '/users/99999999'
    When method GET
    Then status 400

  @negative
  Scenario: mandar mal el email
    Given path '/users'
    And request { name: 'Bad User', email: 'correo-falso', password: 'password123', avatar: 'https://placeimg.com/640/480/any' }
    When method POST
    Then status 400
    And match response.statusCode == 400
    And match response.error == 'Bad Request'

  @negative
  Scenario: crear usuario sin password da error 400
    Given path '/users'
    And request { name: 'No Pass', email: 'nopass99@testmail.com', avatar: 'https://placeimg.com/640/480/any' }
    When method POST
    Then status 400
    And match response.statusCode == 400
    And match response.error == 'Bad Request'
