CREATE TABLE kategoria (
	id_kategorii INT AUTO_INCREMENT PRIMARY KEY,
    nazwa VARCHAR(50) NOT NULL
);

DESC kategoria;

DROP TABLE kategoria;

ALTER TABLE kategoria
-- ADD COLUMN data_utworzenia DATE;
DROP COLUMN data_utworzenia;


INSERT INTO kategoria (nazwa)
VALUES ('Akcesoria');

INSERT INTO kategoria
VALUES
	(2, 'Sprzęt peryferyjny'),
    (3, 'Ogród');
    

SELECT * FROM kategoria;

UPDATE kategoria
SET nazwa = 'Sport'
WHERE id_kategorii = 3;

DELETE FROM kategoria WHERE id_kategorii = 3;



CREATE TABLE produkt (
	id_produktu INT AUTO_INCREMENT PRIMARY KEY,
    nazwa VARCHAR(50) DEFAULT 'automatyczna',
    data_dodania DATE,
    id_kategorii INT,
    FOREIGN KEY(id_kategorii)
		REFERENCES kategoria(id_kategorii)
);

DESC produkt;

INSERT INTO produkt
VALUES (1, 'Myszka', '2026-10-29', 2);

SELECT * FROM produkt;

DELETE FROM kategoria WHERE id_kategorii = 2;

ALTER TABLE product
DROP FOREIGN KEY product_ibfk_1,
ADD FOREIGN KEY (id_kategorii)
	REFERENCES kategoria(id_kategorii)
    ON DELETE SET NULL;
    
SELECT * FROM produkt;




CREATE TABLE zadania (
	id_zadania INT AUTO_INCREMENT PRIMARY KEY,
    nazwa_zadania VARCHAR(150) NOT NULL,
    priorytet ENUM('normalny', 'wysoki', 'niski'),
    opis VARCHAR(300) NULL,
    pracownik FOREIGN KEY
);
    