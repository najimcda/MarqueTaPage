package com.marquetapage.Backend.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record BookRequest(
        @NotBlank String title,
        @NotBlank String author,
        String cover,
        @Size(max = 13) String isbn,
        String publisher,
        Integer publicationYear
) {}
