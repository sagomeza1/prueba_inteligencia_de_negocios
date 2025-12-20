use CapaOro;
go

-- CREACION DE LA CAPA ORO --
-- Se eliminan las tablas previamente creadas

if object_id(N'dbo.tx', 'U') is not null drop table dbo.tx;
if object_id(N'dbo.entidad', 'U') is not null drop table dbo.entidad;
if object_id(N'dbo.clase', 'U') is not null drop table dbo.clase;
if object_id(N'dbo.estado', 'U') is not null drop table dbo.estado;
if object_id(N'dbo.motivo', 'U') is not null drop table dbo.motivo;
if object_id(N'dbo.trm', 'U') is not null drop table dbo.trm;
if object_id(N'dbo.tx_2025', 'U') is not null drop table dbo.tx_2025;

-- Se crean las tablas
create table dbo.tx (
	tx_id				int identity(1,1) not null primary key,
	fecha 				datetime,
	entidad_origen_id 	int,
	clase_id 			int,
	estado_id 			int,
	motivo_id 			int,
	valor 				bigint,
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
	valor bigint,
	fecha datetime,
);
go

create table dbo.tx_2025 (
	tx_id				int identity(1,1) not null primary key,
	Fecha				datetime,
	Id_entidad_origen	int,
	Entidad_origen		varchar(10),
	Id_entidad_destino	int,
	Entidad_destino		varchar(10),
	Id_clase_tx			int,
	Clase_tx			varchar(10),
	Id_estado_tx		int,
	Estado_tx			varchar(10),
	Id_motivo_rechazo	int,
	Motivo_rechazo		varchar(100),
	Valor_COP			bigint,
);
go