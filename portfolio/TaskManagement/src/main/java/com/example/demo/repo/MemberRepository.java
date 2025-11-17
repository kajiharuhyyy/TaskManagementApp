package com.example.demo.repo;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.demo.domein.Member;

public interface MemberRepository extends JpaRepository<Member, Long> {
	
	Optional<Member>findByName(String name);

}
