/*1. Answer the question number-1*/
-------------------------------------
SELECT * FROM `posts`;


/*Answer the question number-2*/
---------------------------------------
SELECT posts.title, users.name AS author
FROM posts
inner JOIN users ON posts.author_id = users.id;



/*Answer the question number-3*/
---------------------------------------
INSERT INTO posts ("title","slug", "body", "author_id")
VALUES ("Fourth post", "fourth-post", "This is my post", 1 );



/*Answer the question number-4*/
--------------------------------------
UPDATE posts SET title="Updated First Post" WHERE id=1;



/*Answer the question number-5*/
--------------------------------------
SELECT users.name, COUNT(posts.id) AS total_posts
FROM users
LEFT JOIN posts ON users.id = posts.author_id
GROUP BY users.id;



/*Answer the question number-6*/
--------------------------------------
SELECT * FROM `posts` ORDER BY created_at DESC;



/*Answer the question number-7*/
--------------------------------------
SELECT * FROM `posts` ORDER BY created_at DESC LIMIT 2;



/*Answer the question number-8*/
--------------------------------------
SELECT posts.title, GROUP_CONCAT(tags.name) AS tags FROM posts INNER JOIN post_tag ON posts.id = post_tag.post_id INNER JOIN tags ON post_tag.tag_id = tags.id GROUP BY posts.id;
