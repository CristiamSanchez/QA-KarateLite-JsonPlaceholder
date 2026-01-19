@albums @api
Feature: API Albums - Pruebas CRUD del endpoint /albums
  Descripción: Validación completa de operaciones sobre el recurso Albums

  Background:
    * url baseUrl
    * def albumsPath = '/albums'

  Scenario: GET - Obtener todos los álbumes
    Given path albumsPath
    When method GET
    Then status 200
    And match response == '#array'
    And match response[0] ==
      """
      {
        userId: '#number',
        id: '#number',
        title: '#string'
      }
      """

  Scenario: GET - Obtener un álbum por ID
    Given path albumsPath + '/1'
    When method GET
    Then status 200
    And match response ==
      """
      {
        userId: 1,
        id: 1,
        title: '#string'
      }
      """

  Scenario: GET - Obtener álbumes de un usuario específico
    Given path albumsPath
    And param userId = 1
    When method GET
    Then status 200
    And match response == '#array'
    And match each response == { userId: 1, id: '#number', title: '#string' }

  Scenario: POST - Crear un nuevo álbum
    Given path albumsPath
    And request
      """
      {
        title: 'Nuevo Álbum de Prueba',
        userId: 1
      }
      """
    When method POST
    Then status 201
    And match response.title == 'Nuevo Álbum de Prueba'
    And match response.userId == 1
    And match response.id == '#number'

  Scenario: PUT - Actualizar un álbum existente
    Given path albumsPath + '/1'
    And request
      """
      {
        id: 1,
        title: 'Álbum Actualizado',
        userId: 1
      }
      """
    When method PUT
    Then status 200
    And match response.title == 'Álbum Actualizado'

  Scenario: PATCH - Actualizar parcialmente un álbum
    Given path albumsPath + '/1'
    And request { title: 'Título de Álbum Modificado' }
    When method PATCH
    Then status 200
    And match response.title == 'Título de Álbum Modificado'

  Scenario: DELETE - Eliminar un álbum
    Given path albumsPath + '/1'
    When method DELETE
    Then status 200

  Scenario: GET - Verificar que no exista un álbum con ID inválido
    Given path albumsPath + '/9999'
    When method GET
    Then status 404
