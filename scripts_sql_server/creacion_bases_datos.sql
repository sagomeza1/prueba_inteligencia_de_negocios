-- Crear las bases de datos
use master;
go

-- Capa Bronce: 
if not exists (
    select name
    from sys.databases
    where name = N'CapaBronce'
)
begin
    print 'Creando BD CapaBronce'
    create database CapaBronce;
end
else
begin
    print 'La BD CapaBronce ya existe'
end
go

-- Capa Bronce: 
if not exists (
    select name
    from sys.databases
    where name = N'CapaPlata'
)
begin
    print 'Creando BD CapaPlata'
    create database CapaPlata;
end
else
begin
    print 'La BD CapaPlata ya existe'
end
go

-- Capa Bronce: 
if not exists (
    select name
    from sys.databases
    where name = N'CapaOro'
)
begin
    print 'Creando BD CapaOro'
    create database CapaOro;
end
else
begin
    print 'La BD CapaOro ya existe'
end
go
