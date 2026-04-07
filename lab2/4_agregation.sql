{
    SELECT 
        b.title AS blog_title,
        COUNT(p.post_id) AS posts_count
    FROM Blogs b
    LEFT JOIN Posts p ON b.blog_id = p.blog_id
    GROUP BY b.blog_id
    ORDER BY posts_count DESC;
}

{
    SELECT 
        AVG(comment_count) AS avg_comments_per_post
    FROM (
        SELECT post_id, COUNT(*) AS comment_count
        FROM Comments
        GROUP BY post_id
    ) AS post_comments;
}

{
    SELECT 
        b.title AS blog_title,
        COUNT(s.subscriber_id) AS subscribers_count
    FROM Blogs b
    JOIN Subscriptions s ON b.blog_id = s.blog_id
    GROUP BY b.blog_id
    HAVING COUNT(s.subscriber_id) > 1
    ORDER BY subscribers_count DESC;
}

{
    SELECT 
        MAX(like_count) AS max_likes,
        MIN(like_count) AS min_likes,
        AVG(like_count) AS avg_likes
    FROM (
        SELECT post_id, COUNT(*) AS like_count
        FROM Likes
        GROUP BY post_id
    ) AS post_likes;
}