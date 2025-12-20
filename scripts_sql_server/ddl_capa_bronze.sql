use CapaBronze;
go

-- CREACIÓN DE LA CAPA BRONZE --
-- Se eliminan las tablas previamente creadas

if object_id(N'dbo.tx', 'U') is not null drop table dbo.tx;
if object_id(N'dbo.entidad', 'U') is not null drop table dbo.entidad;
if object_id(N'dbo.clase', 'U') is not null drop table dbo.clase;
if object_id(N'dbo.estado', 'U') is not null drop table dbo.estado;
if object_id(N'dbo.motivo', 'U') is not null drop table dbo.motivo;
if object_id(N'dbo.trm', 'U') is not null drop table dbo.trm;

-- Se crean las tablas
create table dbo.tx (
	tx_id	int identity(1,1) not null primary key,
	trx		int not null,
	valor	bigint not null
);

create table dbo.entidad (
	entidad_id int not null primary key,
	entidad varchar,
);

create table dbo.clase (
	clase_id int not null primary key,
	clase varchar,
);

create table dbo.estado (
	estado_id int not null primary key,
	estado varchar,
);

create table dbo.motivo (
	motivo_id int not null primary key,
	motivo varchar,
);