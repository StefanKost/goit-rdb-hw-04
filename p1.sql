CREATE SCHEMA IF NOT EXISTS LibraryManagement;

USE LibraryManagement;

CREATE TABLE IF NOT EXISTS authors (
    author_id   INT          NOT NULL AUTO_INCREMENT,
    author_name VARCHAR(255) NOT NULL,
    PRIMARY KEY (author_id)
);

CREATE TABLE IF NOT EXISTS genres (
    genre_id   INT          NOT NULL AUTO_INCREMENT,
    genre_name VARCHAR(200) NOT NULL,
    PRIMARY KEY (genre_id)
);

CREATE TABLE IF NOT EXISTS books (
    book_id          INT          NOT NULL AUTO_INCREMENT,
    title            VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id        INT,
    genre_id         INT,
    PRIMARY KEY (book_id),
    CONSTRAINT fk_books_authors_idx FOREIGN KEY (author_id) REFERENCES authors (author_id),
    CONSTRAINT fk_books_genre_idx  FOREIGN KEY (genre_id)  REFERENCES genres  (genre_id)
);

CREATE TABLE IF NOT EXISTS users (
    user_id  INT          NOT NULL AUTO_INCREMENT,
    username VARCHAR(125) NOT NULL,
    email    VARCHAR(255),
    PRIMARY KEY (user_id)
);

CREATE TABLE IF NOT EXISTS borrowed_books (
    borrow_id   INT  NOT NULL AUTO_INCREMENT,
    book_id     INT,
    user_id     INT,
    borrow_date DATE,
    return_date DATE,
    PRIMARY KEY (borrow_id),
    CONSTRAINT fk_borrow_books_idx FOREIGN KEY (book_id) REFERENCES books (book_id),
    CONSTRAINT fk_borrow_users_idx FOREIGN KEY (user_id) REFERENCES users (user_id)
);