package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.RegisterRequest;
import com.marquetapage.Backend.entities.User;
import com.marquetapage.Backend.services.interfaces.dao.ICreate;
import com.marquetapage.Backend.services.interfaces.dao.IDelete;
import com.marquetapage.Backend.services.interfaces.dao.IGetItem;

public interface IUserService {
  User getById(Long id);
  User getCurrentUser();
}



