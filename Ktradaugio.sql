CREATE DATABASE IF NOT EXISTS BookStoreDB;
USE bookstoreDB;

DROP TABLE IF EXISTS Category;

DROP TABLE IF EXISTS Book;

DROP TABLE IF EXISTS BookOrder;


CREATE TABLE Category (
    category_id INT NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    PRIMARY KEY (category_id)
);

CREATE TABLE Book (
    book_id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10, 2),
    category_id  INT,
    PRIMARY KEY (book_id),
    CONSTRAINT fk_book_category FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
    order_id INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    PRIMARY KEY (order_id),
    CONSTRAINT fk_order_book
	FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);

ALTER TABLE Book ADD COLUMN author_name VARCHAR(100) NOT NULL;
ALTER TABLE BookOrder MODIFY customer_name VARCHAR(200);
ALTER TABLE BookOrder ADD CONSTRAINT ck_delivery_date CHECK (delivery_date >= order_date);

INSERT INTO Category (category_id, category_name, description) VALUES
(1,"IT & Tech", "Sách lập trình"),
(2,"Business", "Sách kinh doanh"),
(3,"Novel", "Tiểu thuyết");

INSERT INTO Book (book_id,title,status,publish_date,price,category_id,author_name) VALUES
(1 , "Clean Code" , 1, "2020-05-10" , 500000, 1 , "Robert C. Martin"),
(2 , "Đắc Nhân Tâm" , 0 ,"2018-08-20" , 150000 , 2 , "Dale Carnegie"), 
(3, "JavaScript Nâng cao" , 1 , "2023-01-15", 350000, 1 , "Kyle Simpson"),
(4 , "Nhà Giả Kim", 0 , "2015-11-25" , 120000 , 3 , "Paulo Coelho");

INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) VALUES
(101 , "Nguyen Hai Nam" , 1 , "2025-01-10" , "2025-01-15"),
(102 , "Tran Bao Ngoc" , 3 , "2025-02-05" , "2025-02-10"),
(103 , "Le Hoang Yen" , 4 , "2025-03-12" , NULL);

--

UPDATE Book
SET price = price + 50000
WHERE category_id = 1;

UPDATE BookOrder
SET delivery_date = "2025-12-31"
WHERE delivery_date = NULL;

DELETE FROM BookOrder
WHERE order_date = "2025-02-01";

--

SELECT title , author_name, 
CASE WHEN status = 1 THEN "Còn hàng" ELSE "Hết hàng" END AS status_name
FROM Book;

SELECT title, price, category_name
FROM Book b
INNER JOIN Category c ON c.category_id = b.category_id;

SELECT book_id , title, author_name, price
FROM Book
ORDER BY price DESC LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM Category c
INNER JOIN Book b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT b.book_id , b.title, b.author_name, b.price
FROM Book b
WHERE b.price > (SELECT AVG(price) FROM Book);

SELECT b.book_id , b.title, b.author_name, b.price
FROM Book b
WHERE book_id IN (SELECT DISTINCT book_id FROM BookOrder);

SELECT b.book_id, b.title, b.author_name , b.category_id , b.price
FROM Book b
WHERE b.price = ( SELECT MAX(b2.price) FROM Book b2 WHERE b2.category_id = b.category_id);



