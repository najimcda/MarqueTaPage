package com.marquetapage.Backend.dto.response;

public record BookResponse(
        Long id,
        String title,
        String cover,
        String author,
        String isbn,
        String publisher,
        java.time.LocalDateTime publicationYear,
        Long userId
) {}
