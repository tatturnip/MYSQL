USE grade_keeping;

CREATE TABLE student (
  student_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(20) NOT NULL,
  sex ENUM('F','M') NOT NULL,
  PRIMARY KEY (student_id)
) ENGINE=InnoDB;

CREATE TABLE grade_event (
  event_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  date DATE NOT NULL,
  category ENUM('T','Q') NOT NULL,
  PRIMARY KEY (event_id)
) ENGINE=InnoDB;

CREATE TABLE score (
  student_id INT UNSIGNED NOT NULL,
  event_id INT UNSIGNED NOT NULL,
  score INT NOT NULL,
  PRIMARY KEY (student_id, event_id),
  CONSTRAINT score_ibfk_1 FOREIGN KEY (student_id) REFERENCES student(student_id),
  CONSTRAINT score_ibfk_2 FOREIGN KEY (event_id) REFERENCES grade_event(event_id)
) ENGINE=InnoDB;

CREATE TABLE absence (
  student_id INT UNSIGNED NOT NULL,
  date DATE NOT NULL,
  PRIMARY KEY (student_id, date),
  CONSTRAINT absence_ibfk_1 FOREIGN KEY (student_id) REFERENCES student(student_id)
) ENGINE=InnoDB;