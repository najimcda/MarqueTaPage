package com.marquetapage.Backend.repositories;

import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.entities.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface BookRepository extends JpaRepository<Book, Long> {
    @Query("""
        select b from Book b where b.user = :user
        and (lower(b.title) like lower(concat('%', :search, '%'))
          or lower(b.author) like lower(concat('%', :search, '%')))
        """)
    List<Book> search(@Param("user") User user, @Param("search") String search);

    Optional<Book> findByIdAndUser(Long id, User user);
}