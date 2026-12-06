package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BookRequest;
import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.services.interfaces.dao.*;

import java.util.List;

public interface IBookService extends
  ICreate<Book, BookRequest>,
  IUpdate<Book, BookRequest>,
  IGetItem<Book>, IDelete
{
  List<Book> search(String search);
}


