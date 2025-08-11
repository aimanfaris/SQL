CREATE TABLE students_trim (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    comments VARCHAR(255),
    phone_number VARCHAR(20),
    extra_spaces_column VARCHAR(100)
);

-- Insert Sample Data
INSERT INTO students_trim (full_name, email, comments, phone_number, extra_spaces_column)
VALUES
    ('  John   Doe  ', ' john.doe@example.com ', ' Regular student   ', ' 123-456-7890 ', '   Extra   spaces   '),
    ('Jane   Smith', 'jane.smith@example.com', '  Top   performer ', '123- 456 -7890-', 'Misaligned    '),
    ('   Michael  Brown', ' michael.brown@example.com ', ' Average   performer ', ' 1234567890- ', 'Multiple      spaces   '),
    (' Emily  Johnson   ', 'emily.j@example.com  ', '  Irregular   participation ', NULL, ' Unnecessary trailing  '),
    ('Chris O''Connor ', 'chris.o@example.com', '', '123  456  7890', ' Needs trimming  '),
    ('   ', NULL, ' Missing name and email ', NULL, '    ');

   
-- check data insertion result
select *
from students_trim;


-- 1. Trim Leading and Trailing Spaces
SELECT
    full_name,
    length(full_name) num_of_char_before_trim, --fungsi length menghitung jumlah karakter saja 
    TRIM(full_name) AS cleaned_full_name,
    length(TRIM(full_name)) num_of_char_after_trim
FROM students_trim;

--tidak menggunakan length 
select TRIM(full_name) AS cleaned_full_name
FROM students_trim;

SELECT
    full_name,
    length(full_name) num_of_char_before_trim,
    TRIM(both '' from full_name) AS cleaned_full_name,
    length(trim(both ' ' from full_name)) num_of_char_after_trim
FROM students_trim;

-- 2. Remove Leading Characters Only
SELECT
    student_id,
    phone_number ,
    LTRIM(phone_number) AS cleaned_phone_number
FROM students_trim;

-- 3. Remove Trailing Characters Only
SELECT
    student_id,
    extra_spaces_column ,
    RTRIM(extra_spaces_column) AS cleaned_column
FROM students_trim;

-- 4: Remove Specific Characters (e.g., - or ) from Phone Numbers
SELECT 
    student_id,
    phone_number,
    TRIM(BOTH ' -' FROM phone_number) AS cleaned_phone_number --menghilangkan spasi dan strip 
FROM students_trim;

drop table students;