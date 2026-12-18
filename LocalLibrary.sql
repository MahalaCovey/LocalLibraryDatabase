DROP DATABASE IF EXISTS local_library;
CREATE DATABASE IF NOT EXISTS local_library;

CREATE TABLE local_library.authors (
    author_id INT AUTO_INCREMENT,
    author_first_name VARCHAR(255) NOT NULL,
    author_last_name VARCHAR(255) NOT NULL,
    author_birth_year SMALLINT NOT NULL,
    author_death_year SMALLINT,
    CONSTRAINT author_pk PRIMARY KEY (author_id)
);

CREATE TABLE local_library.publishers (
    publisher_id INT AUTO_INCREMENT,
    publisher_name VARCHAR(255) NOT NULL,
    publisher_website VARCHAR(255),
    CONSTRAINT publishers_pk PRIMARY KEY (publisher_id),
    CONSTRAINT publisher_website_uq UNIQUE (publisher_website)
);
																																	   --
CREATE TABLE local_library.media (
	media_id INT AUTO_INCREMENT,
    author_id INT, -- fk
    publisher_id INT, -- fk
    media_type VARCHAR(255) NOT NULL,
    media_title VARCHAR(255) NOT NULL,
    media_status ENUM('Available', 'Not Available') NOT NULL DEFAULT 'Available',
    location VARCHAR(255) NOT NULL,
    call_no VARCHAR(50),
    year_published SMALLINT NOT NULL,
    isbn_10 VARCHAR(10),
    isbn_13 VARCHAR(13),
    standard_no VARCHAR(13),
    music_no VARCHAR(100),
    CONSTRAINT media_pk PRIMARY KEY (media_id),
    CONSTRAINT media_fk_authors FOREIGN KEY (author_id)
		REFERENCES authors (author_id)
        ON DELETE CASCADE,
	CONSTRAINT media_fk_publishers FOREIGN KEY (publisher_id)
		REFERENCES publishers (publisher_id)
        ON DELETE CASCADE,
	CONSTRAINT isbn_10_uq UNIQUE (isbn_10),
    CONSTRAINT isbn_13_uq UNIQUE (isbn_13),
    CONSTRAINT standard_no_uq UNIQUE (standard_no),
    CONSTRAINT music_no_uq UNIQUE (music_no)
);

CREATE TABLE local_library.patrons (
	card_num VARCHAR(14),
    patron_first_name VARCHAR(255) NOT NULL,
    patron_last_name VARCHAR(255) NOT NULL,
	patron_address VARCHAR(255) NOT NULL,
    patron_telephone VARCHAR(50),
    patron_email VARCHAR(255) NOT NULL,
    CONSTRAINT patrons_pk PRIMARY KEY (card_num)
);

CREATE TABLE local_library.checkouts (
	checkout_id INT AUTO_INCREMENT,
    card_num VARCHAR(14), -- fk
    media_id INT, -- fk
    checkout_date DATE NOT NULL DEFAULT (CURRENT_DATE()),
    due_date DATE NOT NULL,
    date_now DATE NOT NULL, 
    renewed_times TINYINT,
    overdue_fine DECIMAL(9, 2),
    returned BOOLEAN DEFAULT (FALSE),
    CONSTRAINT checkouts_pk PRIMARY KEY (checkout_id),
    CONSTRAINT checkouts_fk_patrons FOREIGN KEY (card_num) 
		REFERENCES patrons (card_num)
        ON DELETE CASCADE,
	CONSTRAINT checkouts_fk_media FOREIGN KEY (media_id)
		REFERENCES media (media_id)
        ON DELETE CASCADE
);

CREATE TABLE local_library.librarians (
	librarian_id INT AUTO_INCREMENT,
    librarian_first_name VARCHAR(255) NOT NULL,
    librarian_last_name VARCHAR(255) NOT NULL,
    librarian_address VARCHAR(255) NOT NULL,
    librarian_telephone VARCHAR(50),
    librarian_email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    manager_id INT, -- fk
    job_title VARCHAR(255) NOT NULL,
    CONSTRAINT librarians_pk PRIMARY KEY (librarian_id),
    CONSTRAINT librarians_fk_librarians FOREIGN KEY (manager_id)
		REFERENCES librarians (librarian_id) 
        ON DELETE CASCADE
);

CREATE TABLE local_library.shelving  (
	shelving_id INT AUTO_INCREMENT,
    librarian_id INT, -- fk
    checkout_id INT, -- fk
    date_shelved DATE NOT NULL DEFAULT (CURRENT_DATE()),
    CONSTRAINT shelving_pk PRIMARY KEY (shelving_id),
    CONSTRAINT shelving_fk_librarians FOREIGN KEY (librarian_id)
		REFERENCES librarians (librarian_id)
        ON DELETE CASCADE,
	CONSTRAINT shelving_fk_checkouts FOREIGN KEY (checkout_id)
		REFERENCES checkouts (checkout_id)
        ON DELETE CASCADE
);

ALTER TABLE local_library.checkouts
	ALTER date_now SET DEFAULT (CURDATE());

ALTER TABLE local_library.librarians
	ALTER job_title SET DEFAULT ('Shelver');

ALTER TABLE local_library.librarians
	MODIFY librarian_telephone VARCHAR(50) NOT NULL;

ALTER TABLE local_library.checkouts
	ADD CHECK (renewed_times >= 0 AND renewed_times <= 3);
    
INSERT INTO local_library.authors VALUES
(DEFAULT, 'J. R. R.', 'Tolkien', 1892, 1973), -- update with: J. R. R. (John Ronald Reuel)
(DEFAULT, 'Robert', 'Anderson', 1966, NULL),
(DEFAULT, 'Mo', 'Willems', 1968, NULL),
(DEFAULT, 'Emily', 'Dickinson', 1830, 1866),
(DEFAULT, 'Lorraine', 'Hansberry', 1930, 1965),
(DEFAULT, 'James', 'Baldwin', 1924, 1987),
(DEFAULT, 'William', 'Shakespeare', 1564, 1616),
(DEFAULT, 'Bram', 'Stoker', 1847, 1912),
(DEFAULT, 'Leah', 'Johnson', 1993, NULL),
(DEFAULT, 'Mitski', 'Miyawaki', 1990, NULL),
(DEFAULT, 'Ludwig van', 'Beethoven', 1770, 1827),
(DEFAULT, 'Martha', 'Stewart', 1941, NULL),
(DEFAULT, 'Louis', 'Armstrong', 1901, 1971),
(DEFAULT, 'Ella', 'Fitzgerald', 1917, 1996),
(DEFAULT, 'Scott', 'Westerfeld', 1963, NULL),
(DEFAULT, 'Dome', 'Karukoski', 1976, NULL),
(DEFAULT, 'Barry', 'Jenkins', 1979, NULL),
(DEFAULT, 'Harold', 'Bloom', 1930, 2019);

INSERT INTO local_library.publishers VALUES
(DEFAULT, '20th Century Fox Home Entertainment', 'https://www.20thcenturystudios.com/'),
(DEFAULT, 'Thunder Bay Press', 'https://www.thunderbaybooks.com/'),
(DEFAULT, 'Houghton Mifflin Harcourt', 'https://www.hmhco.com/'),
(DEFAULT, 'Hyperion Books for Children', 'https://books.disney.com/imprint/hyperion-books-for-children/'),
(DEFAULT, 'Scholastic', 'https://www.scholastic.com/home'),
(DEFAULT, 'University of North Carolina Press', 'https://uncpress.org/'),
(DEFAULT, 'Philomel Books', 'https://www.penguin.com/philomel/'),
(DEFAULT, 'Belknap Press of Havrard University Press', 'https://www.hup.harvard.edu/'),
(DEFAULT, 'Modern Library', 'https://www.randomhousebooks.com/imprint/modern-library/'),
(DEFAULT, 'Vintage Books', 'https://knopfdoubleday.com/imprint/vintage/'),
(DEFAULT, 'Beacon Press', 'http://www.beacon.org/'),
(DEFAULT, 'Annapurna Pictures', 'https://www.annapurna.com/'),
(DEFAULT, 'Recorded Books', 'https://rbmediaglobal.com/recorded-books/'),
(DEFAULT, 'Mint Editions', 'https://encore.wclibrary.info/iii/encore/record/C__Rb1896853?lang=eng'),
(DEFAULT, 'Findaway World', 'https://findaway.com/'),
(DEFAULT, 'Brialliance Audio', 'https://www.brilliancepublishing.com/Collection/Imprint/48'),
(DEFAULT, 'Oxford University Press', 'https://global.oup.com/?cc=us'),
(DEFAULT, 'Universal Home Video', 'https://www.uphe.com/'),
(DEFAULT, 'Dead Oceans', 'https://deadoceans.com/'),
(DEFAULT, 'Decca', 'https://decca.com/'),
(DEFAULT, 'EMI Classics', 'https://shop.emi.com/artists/'),
(DEFAULT, 'Curb', 'https://www.curb.com/'),
(DEFAULT, 'Hip Records', NULL),
(DEFAULT, 'Verve', 'https://www.vervelabelgroup.com/'),
(DEFAULT, 'Clarkson Potter/Publishers', 'https://sellit.bio/clarksonpotter'),
(DEFAULT, 'Simon Pulse', 'https://simonandschusterpublishing.com/simonpulse/');

INSERT INTO local_library.media VALUES
(DEFAULT, 16, 1, 'Blu-ray', 'Tolkien', DEFAULT, 'Blu-ray General', 'Tolk', 2019, NULL, '0024543637707', '024543637707', NULL),
(DEFAULT, 2, 2, 'Book', 'Recipes from the World of Tolkien: Inspired by the Legends', DEFAULT, 'Adult Nonfiction', '641.5 Ande', 
	2020, '1645174425', '9781645174424', NULL, NULL),
(DEFAULT, 1, 3, 'Book', 'The Fellowship of the Ring: Being the First Part of the Lord of the Rings', DEFAULT, 'Adult Fiction', 
	'F Tolk', 2004, '0618574948', '9780618574940', NULL, NULL),
(DEFAULT, 1, 3, 'Book', 'The Two Towers: Being the Second Part of the Lord of the Rings', DEFAULT, 'Adult Fiction', 'F Tolk', 2012,
	'0547928203', '9780547928203', NULL, NULL),
(DEFAULT, 1, 3, 'Book', 'The Return of the King: Being the Third Part of the Lord of the Rings', DEFAULT, 'Adult Fiction', 'F Tolk',
	2012, '054792819X', '9780547928197', NULL, NULL),
(DEFAULT, 1, 3, 'Book', 'The Hobbit: Illustrated Edition', DEFAULT, 'Adult Fiction', 'F Tolk', 2013, '0544174224', '9780544174221', 
	NULL, NULL),
(DEFAULT, 3, 4, 'Book', 'The Pigeon Needs a Bath!', DEFAULT, 'Juvenile Easy', 'E F Will', 2014, '1423190874', '9781423190875',
	NULL, NULL),
(DEFAULT, 3, 4, 'Book', 'The Pigeon Wants a Puppy!', DEFAULT, 'Juvenile Easy', 'E F Will', 2008, '1423109600', '9781423109600',
	NULL, NULL),
(DEFAULT, 3, 4, 'Book', 'The Pigeon Finds a Hot Dog!', DEFAULT, 'Juvenile Easy', 'E F Will', 2004, '0786818697', '9780786818693',
	NULL, NULL),
(DEFAULT, 4, 6, 'Book', 'New Poems of Emily Dickinson', DEFAULT, 'Adult Nonfiction', '811.4 Dick', 1993, '0807844160', NULL, NULL, 
	NULL),
(DEFAULT, 4, 7, 'Book', 'A Brighter Garden', DEFAULT, 'Juvenile Nonfiction', 'J 811.4 Dick', 1990, '0399214909', NULL, NULL, NULL),
(DEFAULT, 4, 8, 'Book', 'The Poems of Emily Dickinson', DEFAULT, 'Adult Nonfiction', '811.4 Dick', 1999, '0674676246', NULL, NULL, 
	NULL),
(DEFAULT, 5, 9, 'Book', 'A Raisin in the Sun', DEFAULT, 'Adult Nonfiction', '812.54 Hans', 1995, '0679601724', NULL, NULL, NULL),    
(DEFAULT, 6, 11, 'Book', 'Nothing Personal', DEFAULT, 'Adult Nonfiction', '	305.800973 Bald', 2021, '0807006424', '9780807006429', 
	NULL, NULL),
(DEFAULT, 6, 10, 'Book', 'If Beale Street Could Talk', DEFAULT, 'Adult Fiction', 'F Bald', 2018, '0525566120', '9780525566120',
	NULL, NULL),
(DEFAULT, 17, 12, 'Blu-ray', 'If Beale Street Could Talk', DEFAULT, 'Blu-ray General', 'If b', 2019, NULL, '0024543566649', 
	'024543566649', '2356664 Annapurna Pictures'),
(DEFAULT, 6, 9, 'Book', 'Go Tell It on the Mountain', DEFAULT, 'Adult Fiction', 'F Bald', 1995, '0679601546', NULL, NULL, NULL),
(DEFAULT, 18, 13, 'Book on CD', 'Shakespeare: The Seven Major Tragedies', DEFAULT, 'CD Book Adult Nonfiction', '822.33 Bloo', 2005, 
	'141935860X', '9781419358609', NULL, 'UC067 Recorded Books'),
(DEFAULT, 7, 14, 'Book', 'The Tragedy of Macbeth', DEFAULT, 'Adult Nonfiction', '822.33 Shak', 2021, '1513271768', '9781513271767',
	NULL, NULL),
(DEFAULT, 7, 15, 'Playaway', 'Romeo and Juliet', DEFAULT, 'Playaway Adult Nonfiction', '822.33 Shak', 2006, '1598953419', NULL, 
	'9781598953411', NULL),
(DEFAULT, 8, 16, 'MP3 CD Book', 'Dracula', DEFAULT, 'MP3-CD Book Fiction', 'F Stok', 2015, '1491585900', '9781491585900', NULL, NULL),
(DEFAULT, 8, 17, 'Book', 'Dracula', DEFAULT, 'Adult Fiction', 'F Stok', 2011, '0199564094', '9780199564095', NULL, NULL),
(DEFAULT, 9, 5, 'Book', 'Rise to the Sun', DEFAULT, 'Young Adult Fiction', 'YA F John', 2021, '1338662236', '9781338662238', NULL, 
	NULL),
(DEFAULT, 9, 5, 'Book', 'You Should See Me in a Crown', DEFAULT, 'Young Adult Fiction', 'YA F John', 2020, '133850326X', '1338662236',
	NULL, NULL),
(DEFAULT, 9, 15, 'Playaway', 'Rise to the Sun', DEFAULT, 'Playaway YA Fiction', 'YA F John', 2021, '1667002147', '9781667002149',
	NULL, '9781667002149'),
(DEFAULT, 10, 19, 'CD Music', 'Be the Cowboy', DEFAULT, 'Adult Compact Disc', 'MR MITS BC M-50 2018', 2018, '6317400687', '9786317400689', 
	'9786317400689', 'DOC150 Dead Oceans'),
(DEFAULT, 11, 20, 'CD Music', 'Beethoven For All: Symphonies 1-9', DEFAULT, 'Adult Compact Disc', 'ES BEET1-9 B-72 2012', 2021,
	NULL, NULL, '028947835110', 'B0016872-02 Decca'),
(DEFAULT, 11, 21, 'CD Music', 'Beethoven: Complete Piano Sonatas', DEFAULT, 'Adult Compact Disc', 'GP BEET CPS L-52 2012', 2012, NULL,
	NULL, '5099946495228', '50999 4 64952 2 8 EMI Classics'),
(DEFAULT, 13, 22, 'CD Music', 'Greatest Hits', DEFAULT, 'Adult Compact Disc', 'MJ ARMS GH A 39', 1990, NULL, NULL, '715187733923', 
	'D2-77339 Curb'), 
(DEFAULT, 13, 23, 'CD Music', 'What a Wonderful Christmas', DEFAULT, 'Adult Compact Disc', 'R ARMS WWC A 65', 1997, NULL, NULL, 
	'076744006523', 'HIPD-40065 Hip Records'),
(DEFAULT, 14, 24, 'CD Music', 'We All Love Ella: Celebrating the First Lady of Song', DEFAULT, 'Adult Compact Disc', 
	'MJ COLL WAL V 30', 2007, NULL, NULL, '602517320642', 'B000883302 Verve'),
(DEFAULT, 14, 24, 'CD Music', 'For The Love Of Ella', DEFAULT, 'Adult Compact Disc', 'MJ FITZ FLE F 65', 1990, NULL, NULL, 
	'4228417652', '841 765-2 Verve'),
(DEFAULT, 12, 25, 'Book', 
	"Martha Stewart's Cake Perfection: 100+ Recipes for the Sweet Classic, from Simple to Stunning: A Baking Book", DEFAULT, 
    'Adult Nonfiction', '641.8653 Stew', 2020, '0593138651', '9780593138656', NULL, NULL),
(DEFAULT, 12, 3, 'Book', "Martha Stewart's Organizing: The Manual for Bringing Order to Your Life, Home and Routines", DEFAULT,
	'Adult Nonficiton', '648.8 Stew', 2020, '1328508250', '9781328508256', NULL, NULL),
(DEFAULT, 12, 25, 'Book', 
	"Martha Stewart's Cookie Perfection: 100+ Recipes to Take Your Sweet Treats to the Next Level: A Baking Book", DEFAULT, 
    'Adult Nonfiction', '641.8654 Stew', 2019, '152476339X', '9781524763398', NULL, NULL),
(DEFAULT, 12, 25, 'Book', "Martha Stewart's Grilling: 125+ Recipes for Gatherings Large and Small: a Cookbook", DEFAULT, 
	'Adult Nonfiction', '641.5784 Stew', 2019, '1524763373', '9781524763374', NULL, NULL),
(DEFAULT, 15, 5, 'Book', 'Impostors', DEFAULT, 'Young Adult Fiction', 'YA F West', 2018, '1338151517', '9781338151510', NULL, NULL),
(DEFAULT, 15, 15, 'Playaway', 'Horizon', DEFAULT, 'Playaway Juvenile Fiction', 'J F West', 2017, '1509427112', '9781509427116',
	NULL, '35086 Findaway World, LLC'),
(DEFAULT, 15, 26, 'Book', 'Pretties', DEFAULT, 'Young Adult Fiction', 'YA F West', 2005, '0689865392', '9780689865398', NULL, NULL),
(DEFAULT, 15, 26, 'Book', 'Uglies', DEFAULT, 'Young Adult Fiction', 'YA F West', 2005, '0689865384', '9780689865381', NULL, NULL);

INSERT INTO local_library.patrons VALUES
('62503997362291', 'Gerry', 'Bookworme', '5901 Overbrooke Rd, Centerville, OH 45440', '+1 937 576 4519', 'booksandworms@gmail.com'),
('96124908477472', 'Susan', 'Glass', '2 S Main St, Washington Township, OH 45458', '+1 937 949 4812', 'susan.glass@yahoo.com'),
('11257676937653', 'Mahala', 'Covey', '288 Monarch Rd, Dayton, OH 45458', '+1 937 434 4577', 'mahala.covey@gmail.com'),
('57569417499632', 'John', 'Watson', '8153 Julian Pl, Centerville, OH 45458', '+1 937 380 5453', 'mysterysolving@gmail.com'),
('29430410322295', 'Mac', 'Bethel', '431 Bentley Oak Ln, Dayton, OH 45458', '+1 937 995 0285', 'doubledoubletoil@gmail.com'),
('45523235732822', 'Nancy', 'Harvey', '900 Buttercreek Cir, Dayton, OH 45458', '+1 937 576 4519', 'nancy.harvey@outlook.com'),
('66816387656203', 'George', 'Well', '8766 Shadycreek Dr, Dayton, OH 45458', '+1 937 578 0754', 'literature1984@gmail.com'),
('57391472002325', 'Bob', 'Cobb', '26 Virginia Ave, Washington Township, OH 45458', NULL, 'bob.cobb@yahoo.com'), 
('77585585717914', 'Rupert', 'Smith', '141 East Dr, Centerville, OH 45458', '+1 937 671 0536', 'rupert.smith@outlook.com'),
('95261129602941', 'Willy', 'Charles', '81 Westerly Dr, Dayton, OH 45458', NULL, 'willy.charles@outlook.com');

INSERT INTO local_library.librarians VALUES
(DEFAULT, 'Valerie', 'Frizzle', '9094 Mary Haynes Dr, Dayton, OH 45458', '+1 937 760 3632', 'valerie.frizzle@library.com', 
	'2021-11-01', NULL, 'President'),
(DEFAULT, 'Tim', 'Pop', '9174 Heather Dr, Dayton, OH 45458', '+1 937 493 6113', 'tim.pop@library.com', '2021-11-04', 1, 
	'Vice President'),
(DEFAULT, 'Mary', 'Hatch', '9364 Stephanie St, Dayton, OH 45458', '+1 937 273 5706', 'mary.hatch@library.com', '2021-11-12', 2, 
	'Inventory Manager'),
(DEFAULT, 'Margaret', 'Gesner', '329 Lightbeam Dr, Dayton, OH 45458', '+1 937 394 8172', 'margaret.gesner@library.com', '2021-11-20', 
	3, DEFAULT),
(DEFAULT, 'Paul', 'Lean', '9345 Shawhan Dr, Dayton, OH 45458', '+1 937 987 2177', 'paul.lean@library.com', '2021-11-22', 3, DEFAULT),
(DEFAULT, 'Barry', 'Strawe', '9107 Shawhan Dr, Dayton, OH 45458', '+1 937 714 8276', 'barry.strawe@library.com', '2021-11-24', 3, 
	DEFAULT);

INSERT INTO local_library.checkouts VALUES
(DEFAULT, '11257676937653', 10, '2021-12-05', '2021-12-12', '2021-12-05', DEFAULT, NULL, DEFAULT);

UPDATE local_library.media
SET media_status = 'Not Available'
WHERE media_id = 10;

UPDATE local_library.checkouts
SET date_now = '2021-12-13', overdue_fine = 1.00,  renewed_times = 1, due_date = DATE_ADD(due_date, INTERVAL 7 DAY)
WHERE checkout_id = 1;

UPDATE local_library.checkouts
SET date_now = '2021-12-16', returned = TRUE
WHERE checkout_id = 1;

INSERT INTO local_library.shelving VALUES
(DEFAULT, 4, 1, '2021-12-17');

UPDATE local_library.media
SET media_status = 'Available'
WHERE media_id = 10;

INSERT INTO local_library.checkouts VALUES
(DEFAULT, '77585585717914', 2, '2021-12-06', '2021-12-13', '2021-12-06', DEFAULT, NULL, DEFAULT),
(DEFAULT, '77585585717914', 3, '2021-12-06', '2021-12-13', '2021-12-06', DEFAULT, NULL, DEFAULT),
(DEFAULT, '77585585717914', 4, '2021-12-06', '2021-12-13', '2021-12-06', DEFAULT, NULL, DEFAULT),
(DEFAULT, '77585585717914', 5, '2021-12-06', '2021-12-13', '2021-12-06', DEFAULT, NULL, DEFAULT),
(DEFAULT, '77585585717914', 6, '2021-12-06', '2021-12-13', '2021-12-06', DEFAULT, NULL, DEFAULT);

UPDATE local_library.media
SET media_status = 'Not Available'
WHERE media_id IN (2, 3, 4, 5, 6);

UPDATE local_library.checkouts
SET date_now = '2021-12-14', overdue_fine = 1.00
WHERE checkout_id IN (2, 3, 4, 5, 6);

UPDATE local_library.checkouts
SET date_now = '2021-12-15', overdue_fine = 2.00
WHERE checkout_id IN (2, 3, 4, 5, 6);

UPDATE local_library.checkouts
SET date_now = '2021-12-16', overdue_fine = 3.00
WHERE checkout_id IN (2, 3, 4, 5, 6);

UPDATE local_library.checkouts
SET date_now = '2021-12-17', returned = TRUE
WHERE checkout_id IN (2, 3, 4, 5, 6);

INSERT INTO local_library.shelving VALUES
(DEFAULT, 5, 2, '2021-1-21'),
(DEFAULT, 5, 3, '2021-1-21'),
(DEFAULT, 5, 4, '2021-1-21'),
(DEFAULT, 5, 5, '2021-1-21'),
(DEFAULT, 5, 6, '2021-1-21');

UPDATE local_library.media
SET media_status = 'Available'
WHERE media_id IN (2, 3, 4, 5, 6);

INSERT INTO local_library.checkouts VALUES
(DEFAULT, '29430410322295', 33, '2021-12-17', '2021-12-24', '2021-12-17', DEFAULT, NULL, DEFAULT),
(DEFAULT, '29430410322295', 35, '2021-12-17', '2021-12-24', '2021-12-17', DEFAULT, NULL, DEFAULT),
(DEFAULT, '29430410322295', 36, '2021-12-17', '2021-12-24', '2021-12-17', DEFAULT, NULL, DEFAULT);

UPDATE local_library.media
SET media_status = 'Not Available'
WHERE media_id IN (33, 35, 36);

UPDATE local_library.checkouts
SET date_now = '2022-02-05', overdue_fine = 42.00
WHERE checkout_id IN (7, 8, 9);

INSERT INTO local_library.checkouts VALUES
(DEFAULT, '62503997362291', 23, '2021-12-28', '2022-01-04', '2021-12-28', DEFAULT, NULL, DEFAULT),
(DEFAULT, '62503997362291', 24, '2021-12-28', '2022-01-04', '2021-12-28', DEFAULT, NULL, DEFAULT);

UPDATE local_library.media
SET media_status = 'Not Available'
WHERE media_id IN (23, 24);

UPDATE local_library.checkouts
SET date_now = '2022-01-27', overdue_fine = 22.00
WHERE checkout_id = 10;

UPDATE local_library.checkouts
SET date_now = '2022-02-04', overdue_fine = 30.00
WHERE checkout_id = 11;

COMMIT;