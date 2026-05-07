-- ========================================================
-- 1. KHỞI TẠO CƠ SỞ DỮ LIỆU
-- ========================================================
DROP DATABASE IF EXISTS miniproject_ss12;
CREATE DATABASE miniproject_ss12;
USE miniproject_ss12;

-- ========================================================
-- 2. TẠO CẤU TRÚC BẢNG (TABLES)
-- ========================================================

CREATE TABLE users (
    user_id     INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id     INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT,
    content     TEXT NOT NULL,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_post_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_post_created_at ON posts(created_at);

CREATE TABLE comments (
    comment_id  INT AUTO_INCREMENT PRIMARY KEY,
    post_id     INT,
    user_id     INT,
    content     TEXT NOT NULL,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comment_post FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
    CONSTRAINT fk_comment_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE friends (
    user_id     INT,
    friend_id   INT,
    status      ENUM('pending', 'accepted') DEFAULT 'pending',
    PRIMARY KEY (user_id, friend_id),
    CONSTRAINT fk_friend_u1 FOREIGN KEY (user_id)   REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_friend_u2 FOREIGN KEY (friend_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT chk_not_self CHECK (user_id <> friend_id)
);

CREATE TABLE likes (
    user_id     INT,
    post_id     INT,
    PRIMARY KEY (user_id, post_id),
    CONSTRAINT fk_like_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_like_post FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE
);

-- ========================================================
-- 3. CHÈN DỮ LIỆU (ĐẦY ĐỦ 50 BẢN GHI MỖI BẢNG)
-- ========================================================

-- Chèn 50 Users
INSERT INTO users (username, password, email) VALUES
('user1','pass1','user1@mail.com'),('user2','pass2','user2@mail.com'),('user3','pass3','user3@mail.com'),('user4','pass4','user4@mail.com'),('user5','pass5','user5@mail.com'),
('user6','pass6','user6@mail.com'),('user7','pass7','user7@mail.com'),('user8','pass8','user8@mail.com'),('user9','pass9','user9@mail.com'),('user10','pass10','user10@mail.com'),
('user11','pass11','user11@mail.com'),('user12','pass12','user12@mail.com'),('user13','pass13','user13@mail.com'),('user14','pass14','user14@mail.com'),('user15','pass15','user15@mail.com'),
('user16','pass16','user16@mail.com'),('user17','pass17','user17@mail.com'),('user18','pass18','user18@mail.com'),('user19','pass19','user19@mail.com'),('user20','pass20','user20@mail.com'),
('user21','pass21','user21@mail.com'),('user22','pass22','user22@mail.com'),('user23','pass23','user23@mail.com'),('user24','pass24','user24@mail.com'),('user25','pass25','user25@mail.com'),
('user26','pass26','user26@mail.com'),('user27','pass27','user27@mail.com'),('user28','pass28','user28@mail.com'),('user29','pass29','user29@mail.com'),('user30','pass30','user30@mail.com'),
('user31','pass31','user31@mail.com'),('user32','pass32','user32@mail.com'),('user33','pass33','user33@mail.com'),('user34','pass34','user34@mail.com'),('user35','pass35','user35@mail.com'),
('user36','pass36','user36@mail.com'),('user37','pass37','user37@mail.com'),('user38','pass38','user38@mail.com'),('user39','pass39','user39@mail.com'),('user40','pass40','user40@mail.com'),
('user41','pass41','user41@mail.com'),('user42','pass42','user42@mail.com'),('user43','pass43','user43@mail.com'),('user44','pass44','user44@mail.com'),('user45','pass45','user45@mail.com'),
('user46','pass46','user46@mail.com'),('user47','pass47','user47@mail.com'),('user48','pass48','user48@mail.com'),('user49','pass49','user49@mail.com'),('user50','pass50','user50@mail.com');

-- Chèn 50 Posts
INSERT INTO posts (user_id, content) VALUES
(1,'post 1'),(2,'post 2'),(3,'post 3'),(4,'post 4'),(5,'post 5'),(6,'post 6'),(7,'post 7'),(8,'post 8'),(9,'post 9'),(10,'post 10'),
(11,'post 11'),(12,'post 12'),(13,'post 13'),(14,'post 14'),(15,'post 15'),(16,'post 16'),(17,'post 17'),(18,'post 18'),(19,'post 19'),(20,'post 20'),
(21,'post 21'),(22,'post 22'),(23,'post 23'),(24,'post 24'),(25,'post 25'),(26,'post 26'),(27,'post 27'),(28,'post 28'),(29,'post 29'),(30,'post 30'),
(31,'post 31'),(32,'post 32'),(33,'post 33'),(34,'post 34'),(35,'post 35'),(36,'post 36'),(37,'post 37'),(38,'post 38'),(39,'post 39'),(40,'post 40'),
(41,'post 41'),(42,'post 42'),(43,'post 43'),(44,'post 44'),(45,'post 45'),(46,'post 46'),(47,'post 47'),(48,'post 48'),(49,'post 49'),(50,'post 50');

-- Chèn 50 Comments
INSERT INTO comments (post_id, user_id, content) VALUES
(1,2,'c1'),(2,3,'c2'),(3,4,'c3'),(4,5,'c4'),(5,6,'c5'),(6,7,'c6'),(7,8,'c7'),(8,9,'c8'),(9,10,'c9'),(10,11,'c10'),
(11,12,'c11'),(12,13,'c12'),(13,14,'c13'),(14,15,'c14'),(15,16,'c15'),(16,17,'c16'),(17,18,'c17'),(18,19,'c18'),(19,20,'c19'),(20,21,'c20'),
(21,22,'c21'),(22,23,'c22'),(23,24,'c23'),(24,25,'c24'),(25,26,'c25'),(26,27,'c26'),(27,28,'c27'),(28,29,'c28'),(29,30,'c29'),(30,31,'c30'),
(31,32,'c31'),(32,33,'c32'),(33,34,'c33'),(34,35,'c34'),(35,36,'c35'),(36,37,'c36'),(37,38,'c37'),(38,39,'c38'),(39,40,'c39'),(40,41,'c40'),
(41,42,'c41'),(42,43,'c42'),(43,44,'c43'),(44,45,'c44'),(45,46,'c45'),(46,47,'c46'),(47,48,'c47'),(48,49,'c48'),(49,50,'c49'),(50,1,'c50');

-- Chèn 50 Friends
INSERT INTO friends (user_id, friend_id, status) VALUES
(1,2,'accepted'),(2,3,'accepted'),(3,4,'accepted'),(4,5,'accepted'),(5,6,'accepted'),(6,7,'accepted'),(7,8,'accepted'),(8,9,'accepted'),(9,10,'accepted'),(10,11,'accepted'),
(11,12,'accepted'),(12,13,'accepted'),(13,14,'accepted'),(14,15,'accepted'),(15,16,'accepted'),(16,17,'accepted'),(17,18,'accepted'),(18,19,'accepted'),(19,20,'accepted'),(20,21,'accepted'),
(21,22,'pending'),(22,23,'pending'),(23,24,'pending'),(24,25,'pending'),(25,26,'pending'),(26,27,'pending'),(27,28,'pending'),(28,29,'pending'),(29,30,'pending'),(30,31,'pending'),
(31,32,'accepted'),(32,33,'accepted'),(33,34,'accepted'),(34,35,'accepted'),(35,36,'accepted'),(36,37,'accepted'),(37,38,'accepted'),(38,39,'accepted'),(39,40,'accepted'),(40,41,'accepted'),
(41,42,'pending'),(42,43,'pending'),(43,44,'pending'),(44,45,'pending'),(45,46,'pending'),(46,47,'accepted'),(47,48,'accepted'),(48,49,'accepted'),(49,50,'accepted'),(50,1,'accepted');

-- Chèn 50 Likes
INSERT INTO likes (user_id, post_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20),
(21,21),(22,22),(23,23),(24,24),(25,25),(26,26),(27,27),(28,28),(29,29),(30,30),
(31,31),(32,32),(33,33),(34,34),(35,35),(36,36),(37,37),(38,38),(39,39),(40,40),
(41,41),(42,42),(43,43),(44,44),(45,45),(46,46),(47,47),(48,48),(49,49),(50,50);

-- ========================================================
-- 4. TẠO VIEW
-- ========================================================

CREATE OR REPLACE VIEW vw_user_info AS
SELECT user_id, username, email, created_at FROM users;

CREATE OR REPLACE VIEW vw_post_statistics AS
SELECT 
    p.post_id, p.content, u.username AS author,
    COUNT(DISTINCT l.user_id) AS total_likes,
    COUNT(DISTINCT c.comment_id) AS total_comments
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY p.post_id, p.content, u.username;

-- ========================================================
-- 5. STORED PROCEDURES
-- ========================================================

DELIMITER //

CREATE PROCEDURE sp_add_user(
    IN p_username VARCHAR(50), IN p_password VARCHAR(255), IN p_email VARCHAR(100)
)
BEGIN
    IF EXISTS (SELECT 1 FROM users WHERE email = p_email) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Email đã được sử dụng';
    ELSE
        INSERT INTO users(username, password, email) VALUES (p_username, p_password, p_email);
    END IF;
END //

CREATE PROCEDURE sp_create_post(
    IN p_user_id INT, IN p_content TEXT, OUT p_post_id INT
)
BEGIN
    INSERT INTO posts(user_id, content) VALUES (p_user_id, p_content);
    SET p_post_id = LAST_INSERT_ID();
END //

CREATE PROCEDURE sp_get_friends(
    IN p_user_id INT, IN p_limit INT, IN p_offset INT
)
BEGIN
    SELECT u.username, u.email
    FROM friends f
    JOIN users u ON f.friend_id = u.user_id
    WHERE f.user_id = p_user_id AND f.status = 'accepted'
    LIMIT p_limit OFFSET p_offset;
END //

DELIMITER ;

-- Kiểm tra dữ liệu sau khi chạy
SELECT * FROM vw_user_info LIMIT 5;
SELECT * FROM vw_post_statistics LIMIT 5;