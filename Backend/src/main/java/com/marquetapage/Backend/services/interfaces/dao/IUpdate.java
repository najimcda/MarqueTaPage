package com.marquetapage.Backend.services.interfaces.dao;

public interface IUpdate<T, R> {
  T update(Long id, R request);
}
