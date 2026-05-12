CREATE DATABASE KIỂMTRATHỰCHÀNHSESSION15;
USE KIỂMTRATHỰCHÀNHSESSION15;

CREATE TABLE  students (
	student_id VARCHAR(5) PRIMARY KEY,
	full_name VARCHAR(50) NOT NULL,
	total_debt DECIMAL(10,2) DEFAULT 0
);

CREATE TABLE subjects (
	subject_id VARCHAR(5) PRIMARY KEY,
	subject_name VARCHAR(50) NOT NULL,
	credits INT CHECK (credits > 0) 
);

CREATE TABLE grades (
    student_id VARCHAR(5),
    subject_id VARCHAR(5),
    score DECIMAL(4,2),
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id),
    CONSTRAINT chk_score CHECK (score BETWEEN 0 AND 10)
);

CREATE TABLE grade_log(
	log_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id VARCHAR(5),
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    old_score DECIMAL(4,2),
    new_score DECIMAL(4,2),
	change_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

insert into students() values
('ST001','lo thi phung',100000),
('ST002','nung bao gia',100000),
('ST003','giang a phao',100000),
('ST004','dem pe le',100000),
('ST005','em be pa',100000);

insert into subjects() values
('MH001','TOÁN',1),
('MH002','VĂN',3),
('MH003','TIẾNG ANH',2),
('MH004','SỬ',5),
('MH005','ĐỊA',6);

INSERT INTO GRADES() VALUES
('ST001','MH002',8),
('ST002','MH001',7),
('ST003','MH003',6),
('ST004','MH005',9),
('ST005','MH004',10);

INSERT INTO GRADE_LOg(student_id,old_score,new_score) VALUES
('ST001',5,6),
('ST002',7,9),
('ST003',6,8),
('ST004',5,9),
('ST005',5,10);

DELIMITER $$

CREATE TRIGGER tg_check_score
BEFORE INSERT ON grades
FOR EACH ROW
BEGIN
    IF NEW.score < 0 THEN
        SET NEW.score = 0;
    ELSEIF NEW.score > 10 THEN
        SET NEW.score = 10;
    END IF;
END; 

$$ DELIMITER ;


