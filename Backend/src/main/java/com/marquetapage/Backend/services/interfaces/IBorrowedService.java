package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.BorrowedRequest;
import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.services.interfaces.dao.*;

import java.util.List;

public interface IBorrowedService extends
  ICreate<Borrowed, BorrowedRequest>,
  IUpdate<Borrowed, BorrowedRequest>,
  IGetItem<Borrowed>, ICollection<Borrowed>
{
  Borrowed giveBack(Long id);
  List<Borrowed> upcoming();
}

