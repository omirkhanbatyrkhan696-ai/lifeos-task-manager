-- LifeOS: деректер қорының схемасы (PostgreSQL / MySQL үйлесімді)
-- Кестелер: levels, users, categories, tasks, achievements, user_achievements, xp_log

-- ========== 1. КЕСТЕЛЕРДІ ҚҰРУ ==========

CREATE TABLE levels (
    level_id      INT PRIMARY KEY,
    level_number  INT NOT NULL,
    xp_required   INT NOT NULL
);

CREATE TABLE users (
    user_id        INT PRIMARY KEY,
    username       VARCHAR(50)  NOT NULL,
    email          VARCHAR(100) NOT NULL,
    password_hash  VARCHAR(255) NOT NULL,
    total_xp       INT NOT NULL,
    level_id       INT NOT NULL,
    FOREIGN KEY (level_id) REFERENCES levels (level_id)
);

CREATE TABLE categories (
    category_id  INT PRIMARY KEY,
    name         VARCHAR(50) NOT NULL
);

CREATE TABLE tasks (
    task_id       INT PRIMARY KEY,
    user_id       INT NOT NULL,
    category_id   INT NOT NULL,
    title         VARCHAR(150) NOT NULL,
    difficulty    VARCHAR(10)  NOT NULL,
    xp_reward     INT NOT NULL,
    due_date      DATE NOT NULL,
    status        VARCHAR(10)  NOT NULL,
    completed_at  TIMESTAMP,
    FOREIGN KEY (user_id)     REFERENCES users (user_id),
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE achievements (
    achievement_id  INT PRIMARY KEY,
    title           VARCHAR(100) NOT NULL,
    description     VARCHAR(255) NOT NULL,
    required_xp     INT NOT NULL
);

-- Аралық кесте: users <-> achievements (M:N)
CREATE TABLE user_achievements (
    user_id         INT NOT NULL,
    achievement_id  INT NOT NULL,
    unlocked_at     TIMESTAMP NOT NULL,
    PRIMARY KEY (user_id, achievement_id),
    FOREIGN KEY (user_id)        REFERENCES users (user_id),
    FOREIGN KEY (achievement_id) REFERENCES achievements (achievement_id)
);

CREATE TABLE xp_log (
    log_id      INT PRIMARY KEY,
    user_id     INT NOT NULL,
    task_id     INT NOT NULL,
    xp_amount   INT NOT NULL,
    created_at  TIMESTAMP NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users (user_id),
    FOREIGN KEY (task_id) REFERENCES tasks (task_id)
);

-- ========== 2. ТЕСТІЛІК ДЕРЕКТЕР ==========

INSERT INTO levels (level_id, level_number, xp_required) VALUES
(1, 1, 0),
(2, 2, 100),
(3, 3, 250),
(4, 4, 500);

INSERT INTO users (user_id, username, email, password_hash, total_xp, level_id) VALUES
(1, 'aidar',  'aidar@mail.kz',  'hash_aidar_123',  80,  1),
(2, 'dana',   'dana@mail.kz',   'hash_dana_456',   150, 2),
(3, 'nurlan', 'nurlan@mail.kz', 'hash_nurlan_789', 0,   1),
(4, 'madina', 'madina@mail.kz', 'hash_madina_012', 0,   1);

INSERT INTO categories (category_id, name) VALUES
(1, 'Оқу'),
(2, 'Спорт'),
(3, 'Жұмыс'),
(4, 'Жеке даму');

INSERT INTO tasks (task_id, user_id, category_id, title, difficulty, xp_reward, due_date, status, completed_at) VALUES
(1, 1, 1, 'Алгоритм лекциясын қайталау', 'medium', 50,  '2026-11-20', 'done', '2026-11-20 10:30:00'),
(2, 1, 2, 'Таңертеңгі жүгіру',            'easy',   30,  '2026-11-21', 'done', '2026-11-21 07:15:00'),
(3, 2, 1, 'Диплом тарауын жазу',          'hard',   100, '2026-11-22', 'done', '2026-11-22 18:00:00'),
(4, 2, 3, 'Апталық есепті жіберу',        'medium', 50,  '2026-11-23', 'done', '2026-11-23 12:40:00'),
(5, 3, 2, 'Жаттығу залына бару',          'easy',   30,  '2026-11-30', 'todo', NULL);

INSERT INTO achievements (achievement_id, title, description, required_xp) VALUES
(1, 'Алғашқы қадам', 'Алғашқы 10 XP жинау',  10),
(2, 'Белсенді',      '50 XP жинау',          50),
(3, 'Жүз XP',        '100 XP жинау',         100),
(4, 'Жарты мың',     '500 XP жинау',         500);

INSERT INTO user_achievements (user_id, achievement_id, unlocked_at) VALUES
(1, 1, '2026-11-20 10:30:00'),
(1, 2, '2026-11-21 07:15:00'),
(2, 1, '2026-11-22 18:00:00'),
(2, 2, '2026-11-22 18:00:00'),
(2, 3, '2026-11-23 12:40:00');

INSERT INTO xp_log (log_id, user_id, task_id, xp_amount, created_at) VALUES
(1, 1, 1, 50,  '2026-11-20 10:30:00'),
(2, 1, 2, 30,  '2026-11-21 07:15:00'),
(3, 2, 3, 100, '2026-11-22 18:00:00'),
(4, 2, 4, 50,  '2026-11-23 12:40:00');

-- ========== 3. СҰРАНЫСТАР ==========

-- Сұраныс 1: 3 кестені JOIN (users + user_achievements + achievements)
-- Әр пайдаланушының ашқан жетістіктері
SELECT u.username, a.title AS achievement, ua.unlocked_at
FROM users u
JOIN user_achievements ua ON ua.user_id = u.user_id
JOIN achievements a       ON a.achievement_id = ua.achievement_id
ORDER BY u.username, ua.unlocked_at;

-- Сұраныс 2: GROUP BY
-- Әр пайдаланушының орындаған тапсырмалар саны және жиналған XP
SELECT u.username,
       COUNT(t.task_id) AS done_tasks,
       SUM(t.xp_reward) AS earned_xp
FROM users u
JOIN tasks t ON t.user_id = u.user_id
WHERE t.status = 'done'
GROUP BY u.username
ORDER BY earned_xp DESC;
