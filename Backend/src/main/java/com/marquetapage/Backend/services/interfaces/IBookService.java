package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BookRequest;
import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.services.interfaces.dao.ICollection;
import com.marquetapage.Backend.services.interfaces.dao.ICreate;
import com.marquetapage.Backend.services.interfaces.dao.IGetItem;
import com.marquetapage.Backend.services.interfaces.dao.IUpdate;

public interface IBookService extends

  ICollection<Book>,
  IGetItem<Book>,
  ICreate<Book, BookRequest>,
  IUpdate<Book, BookRequest>
{

}

