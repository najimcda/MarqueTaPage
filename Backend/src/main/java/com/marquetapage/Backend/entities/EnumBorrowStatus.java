package com.marquetapage.Backend.entities;
import lombok.Getter;

@Getter
public enum EnumBorrowStatus {

  BORROWED("borrowed"),
  RETURNED("returned");


  private final String value;

  EnumBorrowStatus(String value) {
    this.value = value;
  }
}
