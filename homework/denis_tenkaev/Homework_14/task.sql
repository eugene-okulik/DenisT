INSERT INTO students (name, second_name, group_id) VALUES ('Franny', 'Sinatra', null)

SELECT * FROM students ORDER BY id DESC LIMIT 1

INSERT INTO books (title, taken_by_student_id) 
VALUES 
('Great Python', 100035),
('Story of the world', 100035),
('Story of the underworld', 100035)

INSERT INTO `groups` (title, start_date, end_date) 

VALUES ('Groovy group', 'sep2026', 'june2027')

SELECT * FROM `groups` ORDER BY id DESC LIMIT 1

UPDATE students set group_id = 25229 WHERE id = 100035

INSERT INTO subjects (title)
VALUES
('Основы того'), ('Основы этого'),
('SQL Theory'), ('SQL Practice'), ('Carier route')

SELECT * FROM subjects ORDER BY id DESC LIMIT 5

INSERT INTO lessons (title, subject_id)
VALUES
('Начинаем с основ', 23953), ('Вводное занятие', 23953),
('Как все было, урок 1', 23954), ('Как все было, урок 2', 23954),
('Select', 23955), ('Insert', 23955),
('Вводим данные', 23956), ('Удаляем данные', 23956),
('Составляем резюме', 23957), ('Проходим собеседование', 23957)

SELECT * FROM lessons ORDER BY id DESC LIMIT 10

INSERT INTO marks (value, lesson_id, student_id)
VALUES
(4, 77666, 100035), (5, 77667, 100035),
(3, 77668, 100035), (4, 77669, 100035),
(5, 77670, 100035), (5, 77671, 100035),
(4, 77672, 100035), (4, 77673, 100035),
(5, 77674, 100035), (5, 77675, 100035)

SELECT * FROM marks WHERE student_id = 100035

SELECT * FROM books WHERE taken_by_student_id  = 100035

SELECT * FROM students s
JOIN books b on s.id = b.taken_by_student_id
JOIN `groups` g on s.group_id = g.id
JOIN marks m on s.id = m.student_id
JOIN lessons l on l.id = m.lesson_id
JOIN subjects sub on sub.id = l.subject_id where s.id = 100035