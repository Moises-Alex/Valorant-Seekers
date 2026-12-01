# Valorant-Seekers

Diagrama relacional:

Representa la estructura de tablas de la base de datos (MariaDB) de la página web, obtenida a partir del modelo entidad-relación. Cada entidad se convierte en una tabla, y las relaciones se resuelven mediante claves foráneas o tablas intermedias.

    Tablas:

        -usuario: son las cuentas de la página web. Su clave primaria es nombre_usuario y tiene como atributos contrasena (guardada cifrada) y email

        -jugador: es el perfil del jugador consultado. Su clave primaria es id y tiene como atributos nombre_tag (el nombre con su hashtag del juego), region, rango y ult_actualizacion_de_api

        -partida: guarda el rendimiento de un jugador en una partida. Su clave primaria es compuesta (id_jugador, id_partida) y tiene como atributos acs, kills, deaths, assists, headshot_pct y victoria, además de las claves foráneas id_mapa e id_agente

        -mapa: representa los escenarios de las partidas. Su clave primaria es id_mapa y tiene como atributos nombre e imagen

        -agente: son los personajes jugables del juego. Su clave primaria es id_agente y tiene como atributos nombre, rol e imagen

        -video_guia: son los recursos visuales de ayuda para el juego. Su clave primaria es id_video y tiene como atributos titulo, tipo y url, además de las claves foráneas id_mapa e id_agente

        -resultados_aim: almacena los resultados de la práctica de puntería. Su clave primaria es id y tiene como atributos aciertos, fallos y tiempo_reaccion, además de la clave foránea nombre_usuario

        -busca: tabla intermedia que registra los jugadores que busca cada usuario. Su clave primaria es compuesta (nombre_usuario, id_jugador)

        -marca_favorito: tabla intermedia que registra los jugadores que cada usuario marca como favoritos. Su clave primaria es compuesta (nombre_usuario, id_jugador)

    Relaciones:

        -usuario - resultados_aim: un usuario puede practicar muchas veces, pero cada resultado pertenece a un solo usuario (nombre_usuario en resultados_aim)

        -usuario - busca - jugador: un usuario puede buscar a muchos jugadores y un jugador puede ser buscado por muchos usuarios. Al ser una relación de muchos a muchos se resuelve con la tabla busca

        -usuario - marca_favorito - jugador: un usuario puede marcar como favoritos a muchos jugadores y un jugador puede ser favorito de muchos usuarios. Al ser una relación de muchos a muchos se resuelve con la tabla marca_favorito

        -jugador - partida: un jugador participa en muchas partidas, pero cada registro de partida pertenece a un solo jugador (id_jugador en partida)

        -partida - mapa: muchas partidas se juegan en un mismo mapa, pero cada partida se juega en un único mapa (id_mapa en partida)

        -partida - agente: muchas partidas se juegan con un mismo agente, pero en cada partida el jugador usa un único agente (id_agente en partida)

        -mapa y agente - video_guia: cada vídeo guía está asociado a un mapa y a un agente, y un mismo mapa o agente puede tener varios vídeos (id_mapa e id_agente en video_guia)
