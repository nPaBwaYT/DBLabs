INSERT INTO Users (username, email, password_hash) VALUES
('alex_writer', 'alex@example.com', 'hash1'),
('blogger_john', 'john@example.com', 'hash2'),
('reader_mike', 'mike@example.com', 'hash3'),
('cool_anna', 'anna@example.com', 'hash4'),
('tech_katy', 'katy@example.com', 'hash5');

INSERT INTO Blogs (owner_id, title, description) VALUES
(1, 'Алекс пишет', 'О жизни и IT'),
(2, 'John’s Diary', 'Личный блог'),
(4, 'Anna Travels', 'Путешествия и фото'),
(5, 'Katy Dev', 'Программирование и карьера');

INSERT INTO Posts (blog_id, title, content) VALUES
(1, 'Почему PostgreSQL', 'Текст про базы данных...'),
(1, 'Как учить SQL', 'Советы начинающим...'),
(2, 'Мой день', 'Сегодня было...'),
(3, 'Париж', 'Фото и впечатления'),
(3, 'Лондон', 'Краткий гид'),
(4, 'Как стать тимлидом', 'Мой опыт');

INSERT INTO Subscriptions (subscriber_id, blog_id) VALUES
(3, 1), (3, 2), (3, 4),
(5, 1), (5, 3),
(2, 4), (4, 2);

INSERT INTO Comments (post_id, author_id, text) VALUES
(1, 3, 'Отличная статья!'),
(1, 5, 'Полезно, спасибо'),
(2, 3, 'Жду продолжения'),
(4, 5, 'Красивое фото'),
(4, 2, 'Хочу туда'),
(6, 1, 'А как насчёт soft skills?');

INSERT INTO Likes (post_id, user_id) VALUES
(1, 3), (1, 5), (2, 3), (4, 5), (4, 2), (6, 1), (6, 3);