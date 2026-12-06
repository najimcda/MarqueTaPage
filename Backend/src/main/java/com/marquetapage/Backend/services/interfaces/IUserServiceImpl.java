package com.marquetapage.Backend.services.interfaces;

import com.marquetapage.Backend.entities.User;
import com.marquetapage.Backend.repositories.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.Objects;

@Service
public class IUserServiceImpl implements IUserService {
  private final UserRepository userRepository;

  public IUserServiceImpl(UserRepository userRepository) {
    this.userRepository = userRepository;
  }

  @Override
  public User getById(Long id) {
    return userRepository.findById(id)
      .orElseThrow(() -> new ResponseStatusException(HttpStatus.UNAUTHORIZED));
  }

  @Override
  public User getCurrentUser() {
    Authentication auth = SecurityContextHolder.getContext().getAuthentication();
    if (auth == null || !(auth.getPrincipal() instanceof Jwt jwt))
      throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
    return getById(Long.valueOf(Objects.requireNonNull(jwt.getSubject())));
  }
}
