use EPNTinder
go

-- Configuración de la base de datos
insert into Sexo 
(  Descripcion  ) values 
(  'Masculino'  ),
(  'Femenino'   ),
(  'Asexual'    ),
(  'Hibrido'    )
go
-- select * from Sexo
-- delete from Sexo
-- truncate table Sexo

insert into EstadoCivil 
(  Descripcion  ) values 
(  'Soltero'    ),
(  'Casado'     ),
(  'Divorciado' ),
(  'Viudo'      )
go
insert into Nacionalidad 
(  Descripcion  ,Idioma  ) values 
(  'Peruana'    , 'Español' ),
(  'Argentina'  , 'Español' ),
(  'Mexicana'   , 'Español' ),
(  'Colombiana' , 'Español' ),
(  'Chilena'    , 'Español' ),
(  'Ecuatoriana' , 'Español' ),
(  'Boliviana'   , 'Español' ),
(  'Paraguaya'   , 'Español' ),
(  'Uruguaya'    , 'Español' ),
(  'Venezolana'  , 'Español' ),
(  'Española'    , 'Español' ),
(  'Italiana'    , 'Italiano' ),
(  'Francesa'    , 'Francés' ),
(  'Alemana'     , 'Alemán' ),
(  'Japonesa'    , 'Japonés' ),
(  'China'       , 'Chino' ),
(  'India'       , 'Hindi' ),
(  'Rusa'        , 'Ruso' ),
(  'Estadounidense', 'Inglés' )
GO

insert into Raza (Descripcion) values 
('Mestizo'),
('Blanco'),
('Indígena'),
('Afroecuatoriano'),
('Montubio'),
('Asiático'),
('Otro')
GO


