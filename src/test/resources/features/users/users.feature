@users @api
Feature: API Users - Pruebas CRUD del endpoint /users
  Descripción: Validación completa de operaciones sobre el recurso Users

  Background:
    * url baseUrl
    * def usersPath = '/users'

  Scenario: GET - Obtener todos los usuarios
    Given path usersPath
    When method GET
    Then status 200
    And match response == '#array'
    And match response[0] ==
      """
      {
        id: '#number',
        name: '#string',
        username: '#string',
        email: '#string',
        address: '#object',
        phone: '#string',
        website: '#string',
        company: '#object'
      }
      """

  Scenario: GET - Obtener un usuario por ID
    Given path usersPath + '/1'
    When method GET
    Then status 200
    And match response ==
      """
      {
        id: 1,
        name: '#string',
        username: '#string',
        email: '#string',
        address: {
          street: '#string',
          suite: '#string',
          city: '#string',
          zipcode: '#string',
          geo: {
            lat: '#string',
            lng: '#string'
          }
        },
        phone: '#string',
        website: '#string',
        company: {
          name: '#string',
          catchPhrase: '#string',
          bs: '#string'
        }
      }
      """

  Scenario: GET - Filtrar usuarios por username
    Given path usersPath
    And param username = 'Bret'
    When method GET
    Then status 200
    And match response == '#array'
    And match response[0].username == 'Bret'

  Scenario: POST - Crear un nuevo usuario
    Given path usersPath
    And request
      """
      {
        name: 'Usuario de Prueba',
        username: 'testuser',
        email: 'test@example.com',
        phone: '123-456-7890',
        website: 'test.com',
        address: {
          street: 'Test Street',
          suite: 'Apt. 100',
          city: 'Test City',
          zipcode: '12345',
          geo: {
            lat: '0.0',
            lng: '0.0'
          }
        },
        company: {
          name: 'Test Company',
          catchPhrase: 'Testing is important',
          bs: 'quality assurance'
        }
      }
      """
    When method POST
    Then status 201
    And match response.name == 'Usuario de Prueba'
    And match response.username == 'testuser'
    And match response.email == 'test@example.com'
    And match response.id == '#number'

  Scenario: PUT - Actualizar un usuario existente
    Given path usersPath + '/1'
    And request
      """
      {
        id: 1,
        name: 'Usuario Actualizado',
        username: 'updateduser',
        email: 'updated@example.com',
        phone: '999-888-7777',
        website: 'updated.com',
        address: {
          street: 'Updated Street',
          suite: 'Apt. 200',
          city: 'Updated City',
          zipcode: '54321',
          geo: {
            lat: '1.0',
            lng: '1.0'
          }
        },
        company: {
          name: 'Updated Company',
          catchPhrase: 'Updated phrase',
          bs: 'updated bs'
        }
      }
      """
    When method PUT
    Then status 200
    And match response.name == 'Usuario Actualizado'

  Scenario: PATCH - Actualizar parcialmente un usuario
    Given path usersPath + '/1'
    And request { email: 'newemail@example.com' }
    When method PATCH
    Then status 200
    And match response.email == 'newemail@example.com'

  Scenario: DELETE - Eliminar un usuario
    Given path usersPath + '/1'
    When method DELETE
    Then status 200

  Scenario: GET - Verificar que no exista un usuario con ID inválido
    Given path usersPath + '/9999'
    When method GET
    Then status 404
