package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BookRequest;
import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.entities.User;
import com.marquetapage.Backend.repositories.BookRepository;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@AllArgsConstructor
public class IBookServiceImpl implements IBookService {

  private BookRepository bookRepository;
  private IBookService bookService;
  private IUserService userService;

  @Override
  public Book create(BookRequest dto) {
    User user = userService.getById("1L");
    Book book  = new Book();
    book.setUser(user);
    return book;
  }

  @Override
  public Book getById(String id) {
    return null;
  }

  @Override
  public Book update(String id, BookRequest dto) {
    return null;
  }
}
