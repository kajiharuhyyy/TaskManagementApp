package com.example.demo.repo;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.domein.Member;
import com.example.demo.domein.Task;
import com.example.demo.domein.TaskStatus;

public interface TaskRepository extends JpaRepository<Task, Long> {
	
	List<Task> findByStatus(TaskStatus status);
	
	List<Task> findByAssigneeId(Member assignee);
	
	List<Task> findByAssigneeIdAndStatus(Member assignee, TaskStatus status);

}
