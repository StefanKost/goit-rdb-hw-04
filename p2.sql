USE LibraryManagement;

INSERT INTO authors (author_name)
VALUES
    ('Іван Франко'),
    ('Леся Українка');

INSERT INTO genres (genre_name)
VALUES
    ('Поезія'),
    ('Драма');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES
    ('Мойсей', 1913, 1, 1),
    ('Лісова пісня', 1911, 2, 2);

INSERT INTO users (username, email)
VALUES
    ('ivan_petrenko', 'ivan@example.com'),
    ('olha_kovalenko', 'olha@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES
    (1, 1, '2026-03-01', '2026-03-10'),
    (2, 2, '2026-03-05', NULL);