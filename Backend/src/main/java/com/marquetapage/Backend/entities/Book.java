package com.marquetapage.Backend.entities;
import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
public class Book {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @Column(nullable = false)
  private String title;

  @Column
  private String cover;

  @Column(nullable = false)
  private String cover;

  @Column(nullable = false)
  private String author;

  @Column( length = 13)
  private String isbn;

  @Column
  private String publisher;

  @Column(nullable = false)
  @CreationTimestamp
  private LocalDateTime publicationYear;

  @ManyToOne(optional = false)
  @JoinColumn(nullable = false)
  private User user;



}
