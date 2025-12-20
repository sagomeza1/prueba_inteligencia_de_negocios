use CapaBronze;
go

-- CREACI�N DE LA CAPA BRONZE --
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
	trx		bigint not null,
	valor	bigint not null
);
go

create table dbo.entidad (
	entidad_id int not null primary key,
	entidad varchar(10),
);
go

create table dbo.clase (
	clase_id int not null primary key,
	clase varchar(10),
);
go

create table dbo.estado (
	estado_id int not null primary key,
	estado varchar(10),
);
go

create table dbo.motivo (
	motivo_id int not null primary key,
	motivo varchar(100),
);
go

create table dbo.trm (
	trm_id int identity(1,1) not null primary key,
	valor varchar(20),
	fecha varchar(30) ,
);
go