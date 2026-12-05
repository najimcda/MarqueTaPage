package com.marquetapage.Backend.dto.response;

import java.time.LocalDateTime;

public record BorrowedResponse(
        Long id,
        String title,
        String author,
        LocalDateTime borrowDate,
        LocalDateTime dueDate,
        LocalDateTime returnDate,
        String status,
        Long userId
) {}