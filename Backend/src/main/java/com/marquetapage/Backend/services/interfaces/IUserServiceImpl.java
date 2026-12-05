package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.dto.request.RegisterRequest;
import com.marquetapage.Backend.entities.User;
import com.marquetapage.Backend.repositories.UserRepository;

public class IUserServiceImpl implements IUserService {

  private UserRepository userRepository;

  @Override
  public User create (RegisterRequest dto){
    return null;
  }

  @Override
  public boolean delete (String id){
    return false;
  }

  @Override
  public User getById (String id){
    return userRepository
      .findById(Long.valueOf(id))
      .orElse(null);
  }

}
