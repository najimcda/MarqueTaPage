package com.marquetapage.Backend.services.interfaces.dao;

public interface IUpdate<T, D> {
  T update(String id, D dto);

}
