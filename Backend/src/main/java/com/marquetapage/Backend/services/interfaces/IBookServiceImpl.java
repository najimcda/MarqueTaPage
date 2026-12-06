package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BookRequest;
import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.repositories.BookRepository;
import lombok.AllArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDateTime;
import java.util.List;

@Service
@AllArgsConstructor
public class IBookServiceImpl implements IBookService {

  private BookRepository bookRepository;
  private IUserService userService;

  @Override
  public List<Book> search(String search) {
    return bookRepository.search(userService.getCurrentUser(), search);
  }

  @Override
  public Book get(Long id) {
    return bookRepository.findByIdAndUser(id, userService.getCurrentUser())
      .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
  }

  @Override
  public Book create(BookRequest dto) {
    Book book = new Book();
    book.setUser(userService.getCurrentUser());
    return fill(book, dto);
  }

  @Override
  public Book update(Long id, BookRequest dto) {
    return fill(get(id), dto);
  }

  @Override
  public void delete(Long id) {
    bookRepository.delete(get(id));
  }

  private Book fill(Book book, BookRequest dto) {
    book.setTitle(dto.title());
    book.setAuthor(dto.author());
    book.setCover(dto.cover());
    book.setIsbn(dto.isbn());
    book.setPublisher(dto.publisher());

    book.setPublicationYear(
            dto.publicationYear() != null
                    ? LocalDateTime.of(dto.publicationYear(), 1, 1, 0, 0)
                    : null
    );

    return bookRepository.save(book);
  }

}
