CREATE TABLE zadania (  
    id_zadania INT AUTO_INCREMENT PRIMARY KEY,     
    nazwa_zadania VARCHAR(150) NOT NULL,     
    priorytet ENUM('normalny', 'wysoki', 'niski'),     
    opis VARCHAR(300) NULL,     
    pracownik INT,
    FOREIGN KEY (pracownik) REFERENCES pracownik(id_pracownika)
);

INSERT INTO zadania (nazwa_zadania, priorytet, opis, pracownik)
SELECT 
    'Przegląd roczny projektów' AS nazwa_zadania, 
    'normalny' AS priorytet, 
    'Proszę o przygotowanie podsumowania swoich zadań.' AS opis, 
    id_pracownika AS pracownik
FROM pracownik;


SELECT * FROM pracownik;



CREATE TABLE projekt (
    id_projektu INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_projektu VARCHAR(150) NOT NULL,
    data_rozpoczecia DATE NOT NULL,
    data_zakonczenia DATE,
    id_projektu_nadrzednego INT,
    FOREIGN KEY (id_projektu_nadrzednego) REFERENCES projekt(id_projektu)
);

ALTER TABLE projekt
ADD COLUMN menadzer_projektu INT;

SELECT * FROM projekt;

ALTER TABLE projekt 
MODIFY COLUMN data_rozpoczecia DATE NOT NULL DEFAULT (CURRENT_DATE);


INSERT INTO projekt (nazwa_projektu, data_ropoczecia, data_zakonczenia, id_projektu_nadrzednego, menadzer_projektu)
VALUES 
	('System', '2026-06-07', '2026-08-09', 1, 'Jan Kowalski' ),
    ('Moduły', '2025-12-22', '2026-04-07', 3, 'Małgorzata Kowalska');






CREATE TABLE sprint (
	id_sprintu INT AUTO_INCREMENT PRIMARY KEY,
    numer_sprintu INT UNSIGNED,
    data_rozpoczecia DATE,
    data_zakonczenia DATE
    
);

ALTER TABLE zadania ADD COLUMN sprint_id INT NULL;



DESCRIBE sprint;

ALTER TABLE zadania 
ADD CONSTRAINT fk_zadania_sprint
FOREIGN KEY (sprint_id) REFERENCES sprint(id_sprintu) ON DELETE SET NULL;

SELECT * FROM sprint;

INSERT INTO sprint (id_sprintu, numer_sprintu, data_rozpoczecia, data_zakonczenia)
VALUES
	('1', '134', '2026-06-06', '2026-06-07');
    

CREATE TABLE status (
	id_statusu INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_statusu VARCHAR(20)
);

INSERT INTO status (id_statusu, nazwa_statusu)
VALUES
	('4', 'obciazenie_serwera'),
    ('7', 'serwer_wylaczony'),
    ('2', 'serwer_wlaczony');
    
SELECT * FROM status;

CREATE TABLE zadanie_has_status (
	id_zdarzenia INT AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (id_zadania) REFERENCES zadanie_has_status(id_zadania),
    FOREIGN KEY (id_statusu) REFERENCES status(id_statusu),
    data_zdarzenia DATETIME CURRENT_TIMESTAMP;
);












    








    




