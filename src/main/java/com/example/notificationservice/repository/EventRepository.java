package com.example.notificationservice.repository;

import com.example.notificationservice.model.Event;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDateTime;
import java.util.List;


public interface EventRepository extends JpaRepository<Event, Long> {
    List<Event> findByEventTimeAfter(LocalDateTime afterTime);
}
