use CapaOro;
go

-- CREACION DE LA CAPA ORO 
-- Se eliminan las tablas previamente creadas

if object_id(N'dbo.fact_tx', 'U') is not null drop table dbo.fact_tx;
if object_id(N'dbo.trxs_acumuladas', 'U') is not null drop table dbo.trxs_acumuladas;
if object_id(N'dbo.dim_entidad', 'U') is not null drop table dbo.dim_entidad;
if object_id(N'dbo.dim_clase', 'U') is not null drop table dbo.dim_clase;
if object_id(N'dbo.dim_estado', 'U') is not null drop table dbo.dim_estado;
if object_id(N'dbo.dim_motivo', 'U') is not null drop table dbo.dim_motivo;
if object_id(N'dbo.dim_trm', 'U') is not null drop table dbo.dim_trm;
if object_id(N'dbo.dim_fecha', 'U') is not null drop table dbo.dim_fecha;
if object_id(N'dbo.tx_2025', 'U') is not null drop table dbo.tx_2025;

-------------------------------
-- Creación de las tablas dim
-------------------------------

create table dbo.dim_entidad (
	entidad_id int not null primary key,
	entidad varchar(10),
);
go

create table dbo.dim_clase (
	clase_id int not null primary key,
	clase varchar(10),
);
go

create table dbo.dim_estado (
	estado_id int not null primary key,
	estado varchar(10),
);
go

create table dbo.dim_motivo (
	motivo_id int not null primary key,
	motivo varchar(100),
);
go

create table dbo.dim_trm (
	trm_id int identity(1,1) not null primary key,
	valor bigint,
	fecha date,
);
go

create table dbo.dim_fecha (
	fecha_id int not null primary key,
	fecha date,
);
go

-------------------------------
-- Creación de la tabla hechos
-------------------------------

create table dbo.fact_tx (
	tx_id				int identity(1,1) not null primary key,
	fecha_id			int,
	entidad_origen_id 	int,
	entidad_destino_id 	int,
	clase_id 			int,
	estado_id 			int,
	motivo_id 			int,
	valor 				bigint,
	valor_trm			bigint,
	constraint fk_tx_origen
		foreign key (entidad_origen_id)
		references dbo.dim_entidad (entidad_id),
	constraint fk_tx_destino
		foreign key (entidad_destino_id)
		references dbo.dim_entidad (entidad_id),
	constraint fk_tx_clase
		foreign key (clase_id)
		references dbo.dim_clase (clase_id),
	constraint fk_tx_estado
		foreign key (estado_id)
		references dbo.dim_estado (estado_id),
	constraint fk_tx_motivo
		foreign key (motivo_id)
		references dbo.dim_motivo (motivo_id),
	constraint fk_tx_fecha
		foreign key (fecha_id)
		references dbo.dim_fecha (fecha_id),
);
go

-------------------------------
-- Creación Tablas Adicionales
-------------------------------

create table dbo.tx_2025 (
	tx_id				int identity(1,1) not null primary key,
	Fecha				date,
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

create table dbo.trxs_acumuladas (
	tr_ac_id int identity(1,1) not null primary key,
	fecha_id int,
	entidad_origen_id int,
	nro_trxs int,
	constraint fk_trx_acu_fecha
		foreign key (fecha_id)
		references dbo.dim_fecha (fecha_id),
	constraint fk_trx_acu_entidad
		foreign key (entidad_origen_id)
		references dbo.dim_entidad (entidad_id),
)