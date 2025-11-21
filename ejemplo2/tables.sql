DROP TABLE IF EXISTS grupo;
DROP TABLE IF EXISTS alumno;
CREATE TABLE grupo (
	id serial not null primary key,
	nombre int not null unique,
	dias varchar(150) not null,
	modulo varchar(100) not null
);

CREATE TABLE alumno (
	id serial not null primary key,
	nombre varchar(255) not null,
	correo varchar(150) not null,
	edad int not null,
	id_grupo int,
	foreign key(id_grupo) references grupo(id)
);

