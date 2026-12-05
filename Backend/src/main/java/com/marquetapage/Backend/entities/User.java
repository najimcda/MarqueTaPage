package com.marquetapage.Backend.entities;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.ArrayList;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
public class User {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @Column(nullable = false )
  private String firstName;

  @Column(nullable = false)
  private String lastName;

  @Column(nullable = false)
  private String email;

  @Column(nullable = false)
  private String password;

  @OneToMany(mappedBy="user")
  @JoinColumn(nullable = false)
  private List<Book> books = new ArrayList<>();

  @OneToMany(mappedBy="user")
  @JoinColumn(nullable = false)
  private List<Borrowed> borrowings = new ArrayList<>();
}
