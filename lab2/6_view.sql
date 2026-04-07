{
    CREATE VIEW TopUsersByLikes AS
    SELECT 
        u.user_id,
        u.username,
        COUNT(l.like_id) AS total_likes_given
    FROM Users u
    LEFT JOIN Likes l ON u.user_id = l.user_id
    GROUP BY u.user_id
    ORDER BY total_likes_given DESC;
}

{
    CREATE VIEW BlogActivity AS
    SELECT 
        b.blog_id,
        b.title,
        COUNT(DISTINCT p.post_id) AS posts_count,
        COUNT(DISTINCT c.comment_id) AS comments_on_blog,
        COUNT(DISTINCT s.subscriber_id) AS subscribers_count,
        COUNT(DISTINCT l.like_id) AS total_likes_on_blog_posts
    FROM Blogs b
    LEFT JOIN Posts p ON b.blog_id = p.blog_id
    LEFT JOIN Comments c ON p.post_id = c.post_id
    LEFT JOIN Subscriptions s ON b.blog_id = s.blog_id
    LEFT JOIN Likes l ON p.post_id = l.post_id
    GROUP BY b.blog_id;
}

{
    CREATE VIEW UserSummary AS
    SELECT 
        u.user_id,
        u.username,
        COUNT(DISTINCT b.blog_id) AS blogs_owned,
        COUNT(DISTINCT s.blog_id) AS subscriptions_count,
        COUNT(DISTINCT c.comment_id) AS comments_written,
        COUNT(DISTINCT l.like_id) AS likes_given
    FROM Users u
    LEFT JOIN Blogs b ON u.user_id = b.owner_id
    LEFT JOIN Subscriptions s ON u.user_id = s.subscriber_id
    LEFT JOIN Comments c ON u.user_id = c.author_id
    LEFT JOIN Likes l ON u.user_id = l.user_id
    GROUP BY u.user_id;
}