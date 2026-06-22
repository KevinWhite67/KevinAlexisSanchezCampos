\c postgres

drop database informes;

create database informes;
\c informes

create table dim_delegacion(
id_delegacion int,
delegación character(20),
constraint pk_delegacion PRIMARY KEY (id_delegacion));

create table dim_incidente(
id_incidente int,
tipo_incidente character(20),
constraint pk_incidente PRIMARY KEY (id_incidente));

create table dim_clasificacion(
id_clasificacion int,
clasificacion character(7),
constraint pk_clasificacion PRIMARY KEY (id_clasificacion));

create table dim_turno(
id_turno int,
turno character(10),
constraint pk_turno PRIMARY KEY (id_turno));

create table fact_incidentes(
fecha date,
id_delegacion int NOT NULL,
id_incidente int NOT NULL,
id_clasificacion int NOT NULL,
id_turno int NOT NULL,
numero_victimas int,
numero_detenciones int,
constraint fk_dim_delegacion_fact_incidentes FOREIGN KEY (id_delegacion) REFERENCES dim_delegacion(id_delegacion),
constraint fk_dim_incidente_fact_incidentes FOREIGN KEY (id_incidente) REFERENCES dim_incidente(id_incidente),
constraint fk_dim_clasificacion_fact_incidentes FOREIGN KEY (id_clasificacion) REFERENCES dim_clasificacion(id_clasificacion),
constraint fk_dim_turno_fact_incidentes FOREIGN KEY (id_turno) REFERENCES dim_turno(id_turno)
);

COPY dim_delegacion
FROM 'C:\dim_delegacion.csv'
DELIMITER ','
CSV HEADER;


COPY dim_incidente
FROM 'C:\dim_incidente.csv'
DELIMITER ','
CSV HEADER;

COPY dim_clasificacion
FROM 'C:\dim_clasificacion.csv'
DELIMITER ','
CSV HEADER;


COPY dim_turno
FROM 'C:\dim_turno.csv'
DELIMITER ','
CSV HEADER;


COPY fact_incidentes
FROM 'C:\fact_incidentes.csv'
DELIMETER ','
CSV HEADER;

/***********************************************************/



