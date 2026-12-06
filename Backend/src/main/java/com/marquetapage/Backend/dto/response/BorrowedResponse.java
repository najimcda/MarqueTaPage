package com.marquetapage.Backend.dto.response;

import java.time.LocalDate;

public record BorrowedResponse(
        Long id,
        String title,
        String author,
        LocalDate borrowDate,
        LocalDate dueDate,
        LocalDate returnDate,
        String status,
        Long userId
) {}