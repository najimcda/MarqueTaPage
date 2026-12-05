package com.marquetapage.Backend.services.interfaces.dao;

public interface IGetItem<T> {
  T getById(String id);
}
