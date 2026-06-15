use EPNTinder
GO
DROP TABLE if exists Suscripcion;
DROP TABLE if exists Mensaje;
DROP TABLE if exists Interaccion;
DROP TABLE if exists Preferencia;
DROP TABLE if exists [Match];
DROP TABLE if exists UsuarioHiper;
DROP TABLE if exists UsuarioAcceso;
DROP TABLE if exists Ocupacion;
DROP TABLE if exists Usuario;
DROP TABLE if exists Hipermedia;
DROP TABLE if exists Raza;
DROP TABLE if exists Sexo;
DROP TABLE if exists EstadoCivil;
DROP TABLE if exists Nacionalidad;
GO
CREATE TABLE Nacionalidad (
    IdNacionalidad     INT IDENTITY(1,1) 
                       CONSTRAINT PK_Nacionalidad_IdNacionalidad PRIMARY KEY CLUSTERED,
    Descripcion        NVARCHAR(30) NOT NULL 
                       CONSTRAINT CK_Nacionalidad_Descripcion UNIQUE,
    Idioma             NVARCHAR(30) NOT NULL,
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_Nacionalidad_Estado DEFAULT ('A')
                       CONSTRAINT CK_Nacionalidad_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL
                       CONSTRAINT DF_Nacionalidad_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL
);
CREATE TABLE EstadoCivil (
    IdEstadoCivil       INT IDENTITY(1,1) 
                       CONSTRAINT PK_EstadoCivil_IdEstadoCivil  PRIMARY KEY CLUSTERED,
    Descripcion         NVARCHAR(15) NOT NULL 
                       CONSTRAINT CK_EstadoCivil_Descripcion UNIQUE,
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_EstadoCivil_Estado DEFAULT ('A') 
                       CONSTRAINT CK_EstadoCivil_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL 
                       CONSTRAINT DF_EstadoCivil_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL
);
CREATE TABLE Sexo (
    IdSexo              INT IDENTITY(1,1)
                       CONSTRAINT PK_Sexo_IdSexo PRIMARY KEY CLUSTERED,
    Descripcion         NVARCHAR(15) NOT NULL
                       CONSTRAINT CK_Sexo_Descripcion CHECK (Descripcion IN ('Masculino', 'Femenino', 'Asexual', 'Hibrido'))UNIQUE,
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_Sexo_Estado DEFAULT ('A')
                       CONSTRAINT CK_Sexo_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL
                       CONSTRAINT DF_Sexo_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL
);
CREATE TABLE Raza (
    IdRaza             INT IDENTITY(1,1) 
                       CONSTRAINT PK_Raza_IdRaza PRIMARY KEY CLUSTERED,
    Descripcion        NVARCHAR(30) NOT NULL 
                       CONSTRAINT CK_Raza_Descripcion UNIQUE,
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_Raza_Estado DEFAULT ('A')
                       CONSTRAINT CK_Raza_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL 
                       CONSTRAINT DF_Raza_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL
);
CREATE TABLE Hipermedia (
    IdHipermedia       INT IDENTITY(1,1) 
                       CONSTRAINT PK_Hipermedia_IdHipermedia PRIMARY KEY CLUSTERED,
    Descripcion        NVARCHAR(30) NOT NULL 
                       CONSTRAINT CK_Hipermedia_Descripcion UNIQUE,
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_Hipermedia_Estado DEFAULT ('A')
                       CONSTRAINT CK_Hipermedia_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL 
                       CONSTRAINT DF_Hipermedia_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL
);
CREATE TABLE Usuario (
    
    IdUsuario           INT IDENTITY(1,1)    
                        CONSTRAINT PK_Usuario_IdUsuario PRIMARY KEY CLUSTERED,
    IdSexo              INT NOT NULL,  
    IdNacionalidad      INT NOT NULL,  
    IdEstadoCivil       INT NOT NULL,  
    IdRaza              INT NOT NULL,
    Nombre              NVARCHAR(50) NOT NULL,
    Apellido            NVARCHAR(50) NOT NULL,
    Nickname            NVARCHAR(50) NOT NULL 
                        CONSTRAINT CK_Usuario_Nickname UNIQUE,
    FechaNacimiento     DATE NOT NULL,
    Direccion           NVARCHAR(200) NULL,
    Altura              INT NULL,
    Peso                INT NULL,
    Ciudad              VARCHAR(100) NULL,
    Biografia           TEXT NULL,
    IRA                 DECIMAL(2,2) NULL,    
    Quitil              INT NULL
                        CONSTRAINT CK_Quitil CHECK (Quitil IN (1, 2, 3, 4, 5)),
    -- Auditoría
    Estado              NVARCHAR(1) NOT NULL 
                        CONSTRAINT DF_Usuario_Estado DEFAULT ('A') 
                        CONSTRAINT CK_Usuario_Estado CHECK (Estado IN ('A','B','X')),
    FechaCreacion       DATETIME NOT NULL 
                        CONSTRAINT DF_Usuario_FechaCreacion DEFAULT GETDATE(),
    FechaModifica       DATETIME NULL,
    IdUsuarioCreacion   INT NULL ,
    IdUsuarioModifica   INT NULL
    -- Relaciones
    CONSTRAINT FK_Usuario_Sexo          FOREIGN KEY (IdSexo)            REFERENCES Sexo(IdSexo),
    CONSTRAINT FK_Usuario_Nacionalidad  FOREIGN KEY (IdNacionalidad)    REFERENCES Nacionalidad(IdNacionalidad),
    CONSTRAINT FK_Usuario_EstadoCivil   FOREIGN KEY (IdEstadoCivil)     REFERENCES EstadoCivil(IdEstadoCivil),
    CONSTRAINT FK_Usuario_Raza          FOREIGN KEY (IdRaza)            REFERENCES Raza(IdRaza)
);  
CREATE TABLE Ocupacion (
    IdOcupacion         INT IDENTITY(1,1)
                        CONSTRAINT PK_Ocupacion_IdOcupacion  PRIMARY KEY CLUSTERED,
    Descripcion         NVARCHAR(30) NOT NULL 
                        CONSTRAINT CK_Ocupacion_Descripcion UNIQUE,
    -- Auditoría
    Estado              VARCHAR(1) NOT NULL 
                        CONSTRAINT DF_Ocupacion_Estado DEFAULT ('A')
                        CONSTRAINT CK_Ocupacion_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion       DATETIME NOT NULL
                        CONSTRAINT DF_Ocupacion_FechaCreacion DEFAULT GETDATE(),
    FechaModifica       DATETIME NULL,
    IdUsuarioCreacion   INT NULL ,
    IdUsuarioModifica   INT NULL,
    -- Relaciones
    CONSTRAINT FK_Ocupacion_Usuario FOREIGN KEY (IdOcupacion) REFERENCES Usuario(IdUsuario)
);
CREATE TABLE UsuarioAcceso (
    IdUsuario           INT PRIMARY KEY CLUSTERED,
    Contrasena          NVARCHAR(255) NOT NULL,    -- Almacenar hash de contraseña
    CorreoElectronico   NVARCHAR(255) NOT NULL UNIQUE,
    -- Auditoría
    Estado              VARCHAR(1) NOT NULL 
                        CONSTRAINT DF_UsuarioAcceso_Estado DEFAULT ('A')
                        CONSTRAINT CK_UsuarioAcceso_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion       DATETIME NOT NULL
                        CONSTRAINT DF_UsuarioAcceso_FechaCreacion DEFAULT GETDATE(),
    FechaModifica       DATETIME NULL,
    IdUsuarioCreacion   INT NULL ,
    IdUsuarioModifica   INT NULL
    -- Relaciones
    CONSTRAINT FK_UsuarioAcceso_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario)
);
CREATE TABLE UsuarioHiper (
    IdUsuarioHiper      INT IDENTITY(1,1) 
                        CONSTRAINT PK_UsuarioHiper_IdUsuarioHiper PRIMARY KEY CLUSTERED,
    IdUsuario           INT NOT NULL,
    IdHipermedia        INT NOT NULL,
    UrlImagen           NVARCHAR(500) NOT NULL,
    OrdenVisualizacion  INT NOT NULL, -- Ej: 1 para la foto principal
    FechaSubida         DATETIME DEFAULT GETDATE(),
    -- Auditoría
    Estado             VARCHAR(1) NOT NULL 
                       CONSTRAINT DF_UsuarioHiper_Estado DEFAULT ('A')
                       CONSTRAINT CK_UsuarioHiper_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion      DATETIME NOT NULL 
                       CONSTRAINT DF_UsuarioHiper_FechaCreacion DEFAULT GETDATE(),
    FechaModifica      DATETIME NULL,
    IdUsuarioCreacion  INT NULL ,
    IdUsuarioModifica  INT NULL,
    -- Relaciones
    CONSTRAINT FK_UsuarioHiper_Usuario      FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario),
    CONSTRAINT FK_UsuarioHiper_Hipermedia   FOREIGN KEY (IdHipermedia) REFERENCES Hipermedia(IdHipermedia)
);
-- 6. Tabla de Match ('Like' mutuo)
CREATE TABLE Match (
    IdMatch         INT IDENTITY(1,1) 
                    CONSTRAINT PK_Match_IdMatch PRIMARY KEY,
    IdUsuario1      INT NOT NULL,
    IdUsuario2      INT NOT NULL,
    Fecha           DATETIME 
                    CONSTRAINT DF_Match_Fecha DEFAULT GETDATE(),
    -- Auditoría
    Estado          VARCHAR(1) NOT NULL 
                    CONSTRAINT DF_Match_Estado DEFAULT ('A') 
                    CONSTRAINT CK_Match_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion   DATETIME NOT NULL
                    CONSTRAINT DF_Match_FechaCreacion DEFAULT GETDATE(),    
    FechaModifica   DATETIME NULL,
    IdUsuarioCreacion INT NULL ,
    IdUsuarioModifica INT NULL,
    -- Relaciones
    CONSTRAINT FK_Match_Usuario1 FOREIGN KEY (IdUsuario1) REFERENCES Usuario(IdUsuario),
    CONSTRAINT FK_Match_Usuario2 FOREIGN KEY (IdUsuario2) REFERENCES Usuario(IdUsuario)
);
GO
-- 4. Tabla de Preferencias de Búsqueda
CREATE TABLE Preferencia (
    IdUsuario       INT PRIMARY KEY, -- Relación 1:1 con usuario
    IdSexo          INT NOT NULL,
    EdadMinima      INT DEFAULT 18,
    EdadMaxima      INT DEFAULT 99,
    Altura          INT NULL,
    Peso            INT NULL,
    Ciudad          VARCHAR(100) NULL,
    IRA             DECIMAL(2,2) NULL, 
    Quitil          INT NULL,
    -- Auditoría
    Estado          VARCHAR(1) NOT NULL
                    CONSTRAINT DF_Preferencia_Estado DEFAULT ('A')
                    CONSTRAINT CK_Preferencia_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion   DATETIME NOT NULL   
                    CONSTRAINT DF_Preferencia_FechaCreacion DEFAULT GETDATE(),
    FechaModifica   DATETIME NULL,
    IdUsuarioCreacion INT NULL ,
    IdUsuarioModifica INT NULL,
    -- Relaciones
    CONSTRAINT FK_Preferencia_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario) ,
    CONSTRAINT FK_Preferencia_Sexo FOREIGN KEY (IdSexo) REFERENCES Sexo(IdSexo),
    CONSTRAINT CK_Rango_Edad CHECK (EdadMinima >= 18 AND EdadMaxima >= EdadMinima)
);
-- 5. Tabla de Interacciones / Deslices (Swipes)
CREATE TABLE Interaccion (
    IdInteraccion       BIGINT IDENTITY(1,1) 
                        CONSTRAINT PK_Interaccion_Id PRIMARY KEY,
    IdUsuario           INT NOT NULL, -- El que desliza
    IdUsuarioEvaluado   INT NOT NULL, -- El que es evaluado
    TipoInteraccion     VARCHAR(20) NOT NULL, -- 'Like', 'Dislike', 'Superlike'
    Fecha               DATETIME 
                        CONSTRAINT DF_Interaccion_Fecha DEFAULT GETDATE(),
    -- Auditoría
    Estado              VARCHAR(1) NOT NULL 
                        CONSTRAINT DF_Interaccion_Estado DEFAULT ('A') 
                        CONSTRAINT CK_Interaccion_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion       DATETIME NOT NULL 
                        CONSTRAINT DF_Interaccion_FechaCreacion DEFAULT GETDATE(),  
    FechaModifica       DATETIME NULL,
    IdUsuarioCreacion   INT NULL ,
    IdUsuarioModifica   INT NULL,
    -- Relaciones   
    CONSTRAINT FK_Interacciones_IdUsuario           FOREIGN KEY (IdUsuario)         REFERENCES Usuario(IdUsuario),
    CONSTRAINT FK_Interacciones_IdUsuarioEvaluado   FOREIGN KEY (IdUsuarioEvaluado) REFERENCES Usuario(IdUsuario),
    CONSTRAINT CK_TipoInteraccion       CHECK   (TipoInteraccion IN ('Like', 'Dislike', 'Superlike')),
    CONSTRAINT UQ_Interaccion_Unica     UNIQUE  (IdUsuario, IdUsuarioEvaluado)    -- Evita duplicados
);
-- 7. Tabla de Mensajes del Chat (Solo si hay Match activo)
CREATE TABLE Mensaje (
    IdMensaje       BIGINT IDENTITY(1,1) 
                    CONSTRAINT PK_Mensaje_IdMensaje PRIMARY KEY,
    IdMatch         INT NOT NULL,
    IdEmisor        INT NOT NULL,
    ContenidoTexto  TEXT NOT NULL,
    FechaEnvio      DATETIME 
                    CONSTRAINT DF_Mensaje_FechaEnvio DEFAULT GETDATE(),
    Leido           BIT DEFAULT 0,
    CONSTRAINT FK_Mensajes_Match  FOREIGN KEY (IdMatch)     REFERENCES Match(IdMatch)       ON DELETE CASCADE,
    CONSTRAINT FK_Mensajes_Emisor FOREIGN KEY (IdEmisor)    REFERENCES Usuario(IdUsuario)   ON DELETE CASCADE
);
GO
-- 8. Tabla de Suscripciones (Monetización / Premium)
CREATE TABLE Suscripcion (
    IdSuscripcion       INT IDENTITY(1,1) 
                        CONSTRAINT PK_Suscripcion_IdSuscripcion PRIMARY KEY,
    IdUsuario           INT NOT NULL,
    TipoPlan            VARCHAR(50) NOT NULL, -- Ej: 'Plus', 'Gold', 'Platinum'
    FechaInicio         DATE NOT NULL,
    FechaFin            DATE NOT NULL,
    EstadoPago          VARCHAR(20) NOT NULL, -- 'Activo', 'Expirado', 'Cancelado'
    -- Auditoría
    Estado              VARCHAR(1) NOT NULL 
                        CONSTRAINT DF_Suscripcion_Estado DEFAULT ('A') 
                        CONSTRAINT CK_Suscripcion_Estado CHECK (Estado IN ('A','X')),
    FechaCreacion       DATETIME NOT NULL 
                        CONSTRAINT DF_Suscripcion_FechaCreacion DEFAULT GETDATE(),
    FechaModifica       DATETIME NULL,  
    IdUsuarioCreacion   INT NULL ,
    IdUsuarioModifica   INT NULL,
    -- Relaciones
    CONSTRAINT FK_Suscripcion_Usuario FOREIGN KEY (IdUsuario) REFERENCES Usuario(IdUsuario) ON DELETE CASCADE,
    CONSTRAINT CK_Suscripcion_FechaInicioFin  CHECK (FechaFin > FechaInicio)
);
GO

-- Índices  para optimizar el rendimiento de las búsquedas y consultas frecuentes
CREATE INDEX IX_Usuario_Sexo    ON Usuario(IdSexo);
CREATE INDEX IX_Usuario_Bio     ON Usuario(Altura, Peso, Ciudad);
CREATE INDEX IX_Interaccion     ON Interaccion(IdUsuario, IdUsuarioEvaluado);
CREATE INDEX IX_Mensaje_Match   ON Mensaje(IdMatch, FechaEnvio);
CREATE INDEX IX_Suscripcion_Usuario ON Suscripcion(IdUsuario DESC);
GO

