LOAD DATA
INFILE 'engine_type.csv'   
REPLACE
INTO TABLE Rodzaj_silnika
FIELDS TERMINATED BY ';'
TRAILING NULLCOLS
(
	id_rodzaju INTEGER EXTERNAL,
	nazwa_rodzaju CHAR
)
