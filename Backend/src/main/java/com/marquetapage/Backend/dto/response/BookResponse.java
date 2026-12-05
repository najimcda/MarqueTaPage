package com.marquetapage.Backend.dto.response;

public record BookResponse(
        Long id,
        String title,
        String author,
        String isbn,
        String publisher,
        Integer publicationYear,
        Long userId
) {}