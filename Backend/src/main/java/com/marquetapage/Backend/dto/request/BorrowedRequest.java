package com.marquetapage.Backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.time.LocalDate;
import java.time.LocalDateTime;

public record BorrowedRequest(@NotBlank String title,
                              @NotBlank String author,
                              @NotNull LocalDate borrowDate,
                              @NotNull LocalDate dueDate) {}
