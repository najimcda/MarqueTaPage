package com.marquetapage.Backend.services.interfaces.dao;

public interface ICreate<T, D> {
  T create(D dto);
}
