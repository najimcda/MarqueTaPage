package com.marquetapage.Backend.repository;

import com.marquetapage.Backend.entity.Book;
import com.marquetapage.Backend.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface BookRepository extends JpaRepository<Book, Long> {
    @Query("""
        select b from Book b where b.owner = :owner
        and (lower(b.title) like lower(concat('%', :search, '%'))
          or lower(b.author) like lower(concat('%', :search, '%')))
        """)
    List<Book> search(@Param("owner") User owner, @Param("search") String search);

    Optional<Book> findByIdAndOwner(Long id, User owner);
}