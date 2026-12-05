package com.marquetapage.Backend.repositories;

import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.entities.User;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface BorrowedRepository extends JpaRepository<Borrowed, Long> {
    List<Borrowed> findByUserAndReturnDateIsNullOrderByDueDateAsc(User user);

    Optional<Borrowed> findByIdAndUser(Long id, User user);

    List<Borrowed> findByUserAndReturnDateIsNullAndDueDateLessThanEqual(User user, LocalDate date);
}