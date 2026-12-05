package com.marquetapage.Backend.entities;
import jakarta.persistence.*;
import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
public class Borrowed {
  @Id
  @GeneratedValue(strategy = GenerationType.IDENTITY)
  private Long id;

  @Column(  nullable = false)
  private String title;

  @Column(nullable = false)
  private String author;

  @Column(nullable = false)
  @CreationTimestamp
  private LocalDateTime borrowDate;

  @Column(nullable = false)
  @CreationTimestamp
  private LocalDateTime dueDate;

  @Column(nullable = false)
  @CreationTimestamp
  private LocalDateTime returnDate;

  @Column(length = 20,  nullable = false)
  private String status = EnumBorrowStatus.BORROWED.getValue();

  @ManyToOne(optional = false)
  @JoinColumn(nullable = false)
  private User user;




}
