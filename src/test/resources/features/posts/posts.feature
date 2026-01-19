@posts @api
Feature: API Posts - Pruebas CRUD del endpoint /posts
  Descripción: Validación completa de operaciones sobre el recurso Posts

  Background:
    * url baseUrl
    * def postsPath = '/posts'

  Scenario: GET - Obtener todos los posts
    Given path postsPath
    When method GET
    Then status 200
    And match response == '#array'
    And match response[0] == 
      """
      {
        userId: '#number',
        id: '#number',
        title: '#string',
        body: '#string'
      }
      """

  Scenario: GET - Obtener un post por ID
    Given path postsPath + '/1'
    When method GET
    Then status 200
    And match response ==
      """
      {
        userId: 1,
        id: 1,
        title: '#string',
        body: '#string'
      }
      """

  Scenario: POST - Crear un nuevo post
    Given path postsPath
    And request 
      """
      {
        title: 'Test Post',
        body: 'Este es un post de prueba',
        userId: 1
      }
      """
    When method POST
    Then status 201
    And match response.title == 'Test Post'
    And match response.body == 'Este es un post de prueba'
    And match response.userId == 1
    And match response.id == '#number'

  Scenario: PUT - Actualizar un post existente
    Given path postsPath + '/1'
    And request
      """
      {
        id: 1,
        title: 'Post Actualizado',
        body: 'Este es un post actualizado',
        userId: 1
      }
      """
    When method PUT
    Then status 200
    And match response.title == 'Post Actualizado'
    And match response.body == 'Este es un post actualizado'

  Scenario: PATCH - Actualizar parcialmente un post
    Given path postsPath + '/1'
    And request { title: 'Título Modificado' }
    When method PATCH
    Then status 200
    And match response.title == 'Título Modificado'

  Scenario: DELETE - Eliminar un post
    Given path postsPath + '/1'
    When method DELETE
    Then status 200

  Scenario: GET - Verificar que no exista un post con ID inválido
    Given path postsPath + '/9999'
    When method GET
    Then status 404
