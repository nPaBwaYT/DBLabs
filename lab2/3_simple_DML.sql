{
    INSERT INTO Users (username, email, password_hash)
    VALUES ('new_reader', 'new@example.com', 'hash_new');
} 

{
    UPDATE Users
    SET username = 'alex_super_writer'
    WHERE user_id = 1;

    UPDATE Posts
    SET title = 'Почему PostgreSQL — лучший выбор'
    WHERE post_id = 1;
}

{
    DELETE FROM Likes
    WHERE user_id = 3 AND post_id = 2;

    DELETE FROM Comments
    WHERE author_id = 1;
}