-- ============================================================
-- Valorant Seekers - Modelo entidad relación (MariaDB 11)
-- ============================================================
SET NAMES utf8mb4;

CREATE TABLE usuario (
    nombre_usuario VARCHAR(50)  NOT NULL,
    contrasena     VARCHAR(255) NOT NULL,
    email          VARCHAR(255) NOT NULL,
    PRIMARY KEY (nombre_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE jugador (
    id                       INT NOT NULL AUTO_INCREMENT,
    nombre_tag               VARCHAR(60) NOT NULL,
    region                   VARCHAR(10) NOT NULL,
    rango                    VARCHAR(30) NULL,
    ult_actualizacion_de_api DATETIME    NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE mapa (
    id_mapa INT NOT NULL AUTO_INCREMENT,
    nombre  VARCHAR(50)  NOT NULL,
    imagen  VARCHAR(255) NULL,
    PRIMARY KEY (id_mapa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE agente (
    id_agente INT NOT NULL AUTO_INCREMENT,
    nombre    VARCHAR(50)  NOT NULL,
    rol       VARCHAR(30)  NOT NULL,
    imagen    VARCHAR(255) NULL,
    PRIMARY KEY (id_agente)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE video_guia (
    id_video  INT NOT NULL AUTO_INCREMENT,
    titulo    VARCHAR(150) NOT NULL,
    tipo      VARCHAR(30)  NOT NULL,
    url       VARCHAR(255) NOT NULL,
    id_mapa   INT NOT NULL,
    id_agente INT NOT NULL,
    PRIMARY KEY (id_video),
    FOREIGN KEY (id_mapa)   REFERENCES mapa (id_mapa),
    FOREIGN KEY (id_agente) REFERENCES agente (id_agente)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE partida (
    id_jugador   INT NOT NULL,
    id_partida   VARCHAR(64) NOT NULL,
    id_mapa      INT NOT NULL,
    id_agente    INT NOT NULL,
    acs          INT NOT NULL DEFAULT 0,
    kills        INT NOT NULL DEFAULT 0,
    deaths       INT NOT NULL DEFAULT 0,
    assists      INT NOT NULL DEFAULT 0,
    headshot_pct DECIMAL(5,2) NOT NULL DEFAULT 0,
    victoria     TINYINT(1)   NOT NULL DEFAULT 0,
    PRIMARY KEY (id_jugador, id_partida),
    FOREIGN KEY (id_jugador) REFERENCES jugador (id),
    FOREIGN KEY (id_mapa)    REFERENCES mapa (id_mapa),
    FOREIGN KEY (id_agente)  REFERENCES agente (id_agente)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE resultados_aim (
    id              INT NOT NULL AUTO_INCREMENT,
    nombre_usuario  VARCHAR(50) NOT NULL,
    aciertos        INT NOT NULL DEFAULT 0,
    fallos          INT NOT NULL DEFAULT 0,
    tiempo_reaccion INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    FOREIGN KEY (nombre_usuario) REFERENCES usuario (nombre_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- usuario "busca" jugador (N:M)
CREATE TABLE busca (
    nombre_usuario VARCHAR(50) NOT NULL,
    id_jugador     INT NOT NULL,
    PRIMARY KEY (nombre_usuario, id_jugador),
    FOREIGN KEY (nombre_usuario) REFERENCES usuario (nombre_usuario),
    FOREIGN KEY (id_jugador)     REFERENCES jugador (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- usuario "marca favorito" jugador (N:M)
CREATE TABLE marca_favorito (
    nombre_usuario VARCHAR(50) NOT NULL,
    id_jugador     INT NOT NULL,
    PRIMARY KEY (nombre_usuario, id_jugador),
    FOREIGN KEY (nombre_usuario) REFERENCES usuario (nombre_usuario),
    FOREIGN KEY (id_jugador)     REFERENCES jugador (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;