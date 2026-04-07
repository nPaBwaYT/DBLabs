{
    SELECT 
        p.title AS post_title,
        u.username AS author_name,
        b.title AS blog_name
    FROM Posts p
    JOIN Blogs b ON p.blog_id = b.blog_id
    JOIN Users u ON b.owner_id = u.user_id;
}

{
    SELECT 
        u.username,
        b.title AS subscribed_blog
    FROM Users u
    LEFT JOIN Subscriptions s ON u.user_id = s.subscriber_id
    LEFT JOIN Blogs b ON s.blog_id = b.blog_id
    ORDER BY u.username;
}

{
    SELECT 
        b.title AS blog_title,
        COUNT(c.comment_id) AS total_comments
    FROM Blogs b
    JOIN Posts p ON b.blog_id = p.blog_id
    LEFT JOIN Comments c ON p.post_id = c.post_id
    GROUP BY b.blog_id
    ORDER BY total_comments DESC;
}