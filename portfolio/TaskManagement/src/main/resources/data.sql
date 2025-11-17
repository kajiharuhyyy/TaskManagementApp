CREATE TABLE members (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(255),
	active BOOLEAN NOT NULL UNIQUE,
);

CREATE TABLE tasks (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
	title VARCHAR(255) NOT NULL,
	description VARCHAR(1000),
	assigned_id BIGINT NOT NULL,
	due_date DATE,
	status VARCHAR(50) NOT NULL,
	work_hour DECIMAL(5,2),
	created_at TIMESTAMP NOT NULL,
	updated_at TIMESTAMP NOT NULL,
	
	CONSTRAINT fk_tasks_assignee
	    FOREIGN KEY (assigned_id)
        REFERENCES menbers(id)
);