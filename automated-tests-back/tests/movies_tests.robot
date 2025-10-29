*** Settings ***
Documentation       Test suite for validating the functionality and features of the Movies section.
Resource            ../resources/keywords/movies.resource

Suite Setup    Start Session

*** Test Cases ***

Create New Movie
    [Tags]    api    movies    creation    admin
    ${login_response}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    ${genres_list}=    Create List    Action
    ${movie_data}=    Create Dictionary    title=Novo Filme Teste    director=Diretor Teste    synopsis=Sinopse do filme    duration=${120}    classification=PG-13    genres=${genres_list}    releaseDate=2024-01-01
    ${response}=    Create Movie    ${token}    ${movie_data}
    Status Should Be    201    ${response}
    Dictionary Should Contain Key    ${response.json()['data']}    _id
    Dictionary Should Contain Key    ${response.json()['data']}    title

Regular User Tries To Create
    [Tags]    api    movies    negative    security
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable  ${login_response.json()['data']['token']}
    ${movie_data}=    Create Dictionary    title=Filme Não Autorizado    director=Diretor
    ${response}=    Create Movie    ${token}    ${movie_data}
    Status Should Be    403    ${response}
    Dictionary Should Contain Value    ${response.json()}    Access denied

List All Movies
    [Tags]    api    movies    query    positive
    ${response}=    Get All Movies
    Should Be Equal As Strings    ${response.status_code}    200
    Should Not Be Empty    ${response.json()}

Get Movie By ID
    [Tags]    api    movies    query    positive
    ${movies_response}=    Get All Movies
    ${movie_id}=    Set Variable    ${movies_response.json()['data'][0]['_id']}
    ${response}=    Get Movie By ID    ${movie_id}
    Should Be Equal As Strings    ${response.status_code}    200
    Dictionary Should Contain Key    ${response.json()['data']}    title

Delete Movie
    [Tags]    api    movies    deletion    admin
    ${login_response}=    Login User    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
   
    # Create a movie
    ${genres_list}=    Create List    Drama
    ${movie_data}=    Create Dictionary    title=Filme Para Deletar    director=Diretor    synopsis=Teste    duration=${90}    classification=PG    genres=${genres_list}    releaseDate=2024-01-01
    ${create_response}=    Create Movie    ${token}    ${movie_data}
    ${movie_id}=    Set Variable    ${create_response.json()['data']['_id']}
   
    # Deleting a movie
    ${response}=    Delete Movie    ${token}    ${movie_id}
    Status Should Be    200    ${response}
    Dictionary Should Contain Value    ${response.json()}    Movie removed

Regular User Tries To Delete Movie
    [Tags]    api    movies    negative    security
    ${login_response}=    Login User    ${USER_EMAIL}    ${USER_PASSWORD}
    ${token}=    Set Variable    ${login_response.json()['data']['token']}
    ${movies_response}=    Get All Movies
    ${movie_id}=    Set Variable    ${movies_response.json()['data'][0]['_id']}
    ${response}=    Delete Movie    ${token}    ${movie_id}
    Status Should Be    403    ${response}
    Dictionary Should Contain Value    ${response.json()}    Access denied
