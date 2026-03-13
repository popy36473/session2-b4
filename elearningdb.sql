create schema elearning;

create table elearning.students(
	student_id serial PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(100) NOT NULL UNIQUE
);

create table elearning.Instructors(
	instructor_id serial PRIMARY KEY,
	first_name varchar(50) NOT NULL,
	last_name varchar(50) NOT NULL,
	email varchar(100) NOT NULL UNIQUE
);


create table elearning.Courses(
	course_id serial PRIMARY KEY,
	course_name varchar(100) NOT NULL,
	instructor_id int references elearning.instructors(instructor_id)
);

create table elearning.Enrollments(
	enrollment_id serial PRIMARY KEY,
	student_id int references elearning.students(student_id),
	course_id int references elearning.courses(course_id),
	enroll_date date NOT NULL
);


create table elearning.Assignments(
	assignment_id serial PRIMARY KEY,
	course_id int references elearning.courses(course_id),
	title varchar(100) NOT NULL,
	due_date date NOT NULL
);

create table elearning.Submissions(
	submission_id serial PRIMARY KEY,
	assignment_id int references elearning.assignments(assignment_id),
	student_id int references elearning.students(student_id),
	submission_date timestamp NOT NULL,
	grade DECIMAL(5, 2) CHECK (grade >= 0 AND grade <= 100)
);
