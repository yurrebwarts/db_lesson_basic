Q1
MariaDB [db_lesson]> CREATE TABLE departments (
    ->     department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(20) NOT NULL,
    ->     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ->     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    -> );
Query OK, 0 rows affected (0.116 sec)

MariaDB [db_lesson]> DESC departments;
+---------------+------------------+------+-----+---------------------+-------------------
------------+
| Field         | Type             | Null | Key | Default             | Extra
            |
+---------------+------------------+------+-----+---------------------+-------------------
------------+
| department_id | int(10) unsigned | NO   | PRI | NULL                | auto_increment
            |
| name          | varchar(20)      | NO   |     | NULL                |
            |
| created_at    | timestamp        | NO   |     | current_timestamp() |
            |
| updated_at    | timestamp        | NO   |     | current_timestamp() | on update current_
timestamp() |
+---------------+------------------+------+-----+---------------------+-------------------
------------+
4 rows in set (0.048 sec)


Q2
MariaDB [db_lesson]> ALTER TABLE people
    -> ADD department_id INT UNSIGNED;
Query OK, 0 rows affected (0.056 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> DESC people;
+---------------+---------------------+------+-----+---------------------+----------------
---------------+
| Field         | Type                | Null | Key | Default             | Extra
               |
+---------------+---------------------+------+-----+---------------------+----------------
---------------+
| person_id     | int(10) unsigned    | NO   | PRI | NULL                | auto_increment
               |
| name          | varchar(20)         | NO   |     | NULL                |
               |
| email         | varchar(255)        | YES  | UNI | NULL                |
               |
| age           | tinyint(3) unsigned | YES  |     | NULL                |
               |
| gender        | tinyint(4)          | YES  |     | NULL                |
               |
| created_at    | timestamp           | NO   |     | current_timestamp() |
               |
| updated_at    | timestamp           | NO   |     | current_timestamp() | on update curre
nt_timestamp() |
| department_id | int(10) unsigned    | YES  |     | NULL                |
               |
+---------------+---------------------+------+-----+---------------------+----------------
---------------+
8 rows in set (0.047 sec)


Q3
MariaDB [db_lesson]> INSERT INTO departments (name) VALUES
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');
Query OK, 5 rows affected (0.019 sec)
Records: 5  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> INSERT INTO people (name, email, department_id, age, gender) VALUES
    -> ('山田太郎', 'yamada@example.com', 1, 25, 1),
    -> ('佐藤花子', 'sato@example.com', 1, 24, 2),
    -> ('鈴木一郎', 'suzuki@example.com', 1, 30, 1),
    ->
    -> ('高橋美咲', 'takahashi@example.com', 2, 28, 2),
    -> ('田中健', 'tanaka@example.com', 2, 31, 1),
    -> ('伊藤優', 'ito@example.com', 2, 26, 1),
    -> ('渡辺彩', 'watanabe@example.com', 2, 29, 2),
    ->
    -> ('小林誠', 'kobayashi@example.com', 3, 35, 1),
    ->
    -> ('加藤愛', 'kato@example.com', 4, 27, 2),
    ->
    -> ('吉田翔', 'yoshida@example.com', 5, 32, 1);
Query OK, 10 rows affected (0.010 sec)
Records: 10  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> INSERT INTO reports (person_id, content) VALUES
    -> (1, '営業資料を作成して提出しました'),
    -> (2, '顧客との打ち合わせを実施しました'),
    -> (3, '新規案件の提案内容を整理しました'),
    -> (4, 'システム設計の確認作業を行いました'),
    -> (5, 'プログラムの不具合を修正しました'),
    -> (6, 'テスト結果をまとめて報告しました'),
    -> (7, '画面レイアウトを改善しました'),
    -> (8, '経費精算の内容を確認しました'),
    -> (9, '採用面接の日程を調整しました'),
    -> (10, '社内ネットワークを点検しました');
Query OK, 10 rows affected (0.006 sec)
Records: 10  Duplicates: 0  Warnings: 0


Q4
MariaDB [db_lesson]> SELECT * FROM people;
+-----------+----------------+-----------------------+------+--------+---------------------+------
---------------+---------------+
| person_id | name           | email                 | age  | gender | created_at          | updat
ed_at          | department_id |
+-----------+----------------+-----------------------+------+--------+---------------------+------
---------------+---------------+
|         1 | 鈴木たかし     | suzuki@gizumo.jp      |   20 |      1 | 2026-07-15 22:57:48 | 2026-
07-15 22:57:48 |          NULL |
|         2 | 田中ゆうこ     | tanaka@gizumo.jp      |   25 |      2 | 2026-07-15 23:00:06 | 2026-
07-15 23:00:06 |          NULL |
|         3 | 福田だいすけ   | fukuda@gizumo.jp      |   42 |      1 | 2026-07-15 23:00:06 | 2026-
07-15 23:00:06 |          NULL |
|         4 | 豊島はなこ     | toyoshima@gizumo.jp   |   34 |      2 | 2026-07-15 23:00:06 | 2026-
07-15 23:00:06 |          NULL |
|         6 | 不思議沢みちこ | NULL                  | NULL |   NULL | 2026-07-15 23:00:06 | 2026-
07-15 23:00:06 |          NULL |
|         7 | 山田太郎       | yamada@example.com    |   25 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             1 |
|         8 | 佐藤花子       | sato@example.com      |   24 |      2 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             1 |
|         9 | 鈴木一郎       | suzuki@example.com    |   30 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             1 |
|        10 | 高橋美咲       | takahashi@example.com |   28 |      2 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             2 |
|        11 | 田中健         | tanaka@example.com    |   31 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             2 |
|        12 | 伊藤優         | ito@example.com       |   26 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             2 |
|        13 | 渡辺彩         | watanabe@example.com  |   29 |      2 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             2 |
|        14 | 小林誠         | kobayashi@example.com |   35 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             3 |
|        15 | 加藤愛         | kato@example.com      |   27 |      2 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             4 |
|        16 | 吉田翔         | yoshida@example.com   |   32 |      1 | 2026-07-29 00:02:21 | 2026-
07-29 00:02:21 |             5 |
+-----------+----------------+-----------------------+------+--------+---------------------+------
---------------+---------------+
15 rows in set (0.001 sec)


MariaDB [db_lesson]> UPDATE people
    -> SET department_id = 1
    -> WHERE department_id IS NULL;
Query OK, 5 rows affected (0.081 sec)
Rows matched: 5  Changed: 5  Warnings: 0

MariaDB [db_lesson]> SELECT person_id, name, department_id
    -> FROM people;
+-----------+----------------+---------------+
| person_id | name           | department_id |
+-----------+----------------+---------------+
|         1 | 鈴木たかし     |             1 |
|         2 | 田中ゆうこ     |             1 |
|         3 | 福田だいすけ   |             1 |
|         4 | 豊島はなこ     |             1 |
|         6 | 不思議沢みちこ |             1 |
|         7 | 山田太郎       |             1 |
|         8 | 佐藤花子       |             1 |
|         9 | 鈴木一郎       |             1 |
|        10 | 高橋美咲       |             2 |
|        11 | 田中健         |             2 |
|        12 | 伊藤優         |             2 |
|        13 | 渡辺彩         |             2 |
|        14 | 小林誠         |             3 |
|        15 | 加藤愛         |             4 |
|        16 | 吉田翔         |             5 |
+-----------+----------------+---------------+
15 rows in set (0.007 sec)

Q5
MariaDB [db_lesson]> SELECT name, age
    -> FROM people
    -> WHERE gender = 1
    -> ORDER BY age DESC;
+--------------+------+
| name         | age  |
+--------------+------+
| 福田だいすけ |   42 |
| 小林誠       |   35 |
| 吉田翔       |   32 |
| 田中健       |   31 |
| 鈴木一郎     |   30 |
| 伊藤優       |   26 |
| 山田太郎     |   25 |
| 鈴木たかし   |   20 |
+--------------+------+
8 rows in set (0.020 sec)

Q6
peopleテーブルから、department_idが1のレコードを取得し、そのレコードのname、email、ageの3つのカラムを、created_atの昇順で表示するSQLです。

Q7
MariaDB [db_lesson]> SELECT name
    -> FROM people
    -> WHERE (age BETWEEN 20 AND 29 AND gender = 2)
    ->    OR (age BETWEEN 40 AND 49 AND gender = 1);
+--------------+
| name         |
+--------------+
| 田中ゆうこ   |
| 福田だいすけ |
| 佐藤花子     |
| 高橋美咲     |
| 渡辺彩       |
| 加藤愛       |
+--------------+
6 rows in set (0.004 sec)

Q8
MariaDB [db_lesson]> SELECT p.*
    -> FROM people p
    -> INNER JOIN departments d
    -> ON p.department_id = d.department_id
    -> WHERE d.name = '営業'
    -> ORDER BY p.age ASC;
+-----------+----------------+---------------------+------+--------+---------------------+--------
-------------+---------------+
| person_id | name           | email               | age  | gender | created_at          | updated
_at          | department_id |
+-----------+----------------+---------------------+------+--------+---------------------+--------
-------------+---------------+
|         6 | 不思議沢みちこ | NULL                | NULL |   NULL | 2026-07-15 23:00:06 | 2026-07
-29 00:36:47 |             1 |
|         1 | 鈴木たかし     | suzuki@gizumo.jp    |   20 |      1 | 2026-07-15 22:57:48 | 2026-07
-29 00:36:47 |             1 |
|         8 | 佐藤花子       | sato@example.com    |   24 |      2 | 2026-07-29 00:02:21 | 2026-07
-29 00:02:21 |             1 |
|         7 | 山田太郎       | yamada@example.com  |   25 |      1 | 2026-07-29 00:02:21 | 2026-07
-29 00:02:21 |             1 |
|         2 | 田中ゆうこ     | tanaka@gizumo.jp    |   25 |      2 | 2026-07-15 23:00:06 | 2026-07
-29 00:36:47 |             1 |
|         9 | 鈴木一郎       | suzuki@example.com  |   30 |      1 | 2026-07-29 00:02:21 | 2026-07
-29 00:02:21 |             1 |
|         4 | 豊島はなこ     | toyoshima@gizumo.jp |   34 |      2 | 2026-07-15 23:00:06 | 2026-07
-29 00:36:47 |             1 |
|         3 | 福田だいすけ   | fukuda@gizumo.jp    |   42 |      1 | 2026-07-15 23:00:06 | 2026-07
-29 00:36:47 |             1 |
+-----------+----------------+---------------------+------+--------+---------------------+--------
-------------+---------------+
8 rows in set (0.015 sec)

Q9
MariaDB [db_lesson]> SELECT AVG(p.age) AS average_age
    -> FROM people p
    -> INNER JOIN departments d
    -> ON p.department_id = d.department_id
    -> WHERE d.name = '開発'
    -> AND p.gender = 2;
+-------------+
| average_age |
+-------------+
|     28.5000 |
+-------------+
1 row in set (0.010 sec)

Q10
MariaDB [db_lesson]> SELECT
    ->     people.name,
    ->     departments.name AS department_name,
    ->     reports.content
    -> FROM people
    -> INNER JOIN departments
    -> ON people.department_id = departments.department_id
    -> INNER JOIN reports
    -> ON people.person_id = reports.person_id;
+----------------+-----------------+------------------------------------+
| name           | department_name | content                            |
+----------------+-----------------+------------------------------------+
| 鈴木たかし     | 営業            | 営業資料を作成して提出しました     |
| 田中ゆうこ     | 営業            | 顧客との打ち合わせを実施しました   |
| 福田だいすけ   | 営業            | 新規案件の提案内容を整理しました   |
| 豊島はなこ     | 営業            | システム設計の確認作業を行いました |
| 不思議沢みちこ | 営業            | テスト結果をまとめて報告しました   |
| 山田太郎       | 営業            | 画面レイアウトを改善しました       |
| 佐藤花子       | 営業            | 経費精算の内容を確認しました       |
| 鈴木一郎       | 営業            | 採用面接の日程を調整しました       |
| 高橋美咲       | 開発            | 社内ネットワークを点検しました     |
+----------------+-----------------+------------------------------------+
9 rows in set (0.006 sec)

Q11
MariaDB [db_lesson]> SELECT people.name
    -> FROM people
    -> LEFT JOIN reports
    -> ON people.person_id = reports.person_id
    -> WHERE reports.person_id IS NULL;
+--------+
| name   |
+--------+
| 田中健 |
| 伊藤優 |
| 渡辺彩 |
| 小林誠 |
| 加藤愛 |
| 吉田翔 |
+--------+
6 rows in set (0.002 sec)
