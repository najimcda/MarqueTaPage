package com.marquetapage.Backend.controllers;

import com.marquetapage.Backend.dto.request.BookRequest;
import com.marquetapage.Backend.dto.response.BookResponse;
import com.marquetapage.Backend.entities.Book;
import com.marquetapage.Backend.services.interfaces.IBookService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/books")
public class BookController {
    private final IBookService service;

    public BookController(IBookService service) { this.service = service; }

    @GetMapping
    public List<BookResponse> list(@RequestParam(defaultValue = "") String search) {
        return service.search(search).stream().map(this::toResponse).toList();
    }

    @GetMapping("/{id}")
    public BookResponse get(@PathVariable Long id) {
        return toResponse(service.get(id));
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public BookResponse create(@Valid @RequestBody BookRequest request) {
        return toResponse(service.create(request));
    }

    @PutMapping("/{id}")
    public BookResponse update(@PathVariable Long id, @Valid @RequestBody BookRequest request) {
        return toResponse(service.update(id, request));
    }

    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable Long id) { service.delete(id); }

    private BookResponse toResponse(Book b) {
        return new BookResponse(b.getId(), b.getTitle(), b.getCover(), b.getAuthor(),
                b.getIsbn(), b.getPublisher(), b.getPublicationYear(), b.getUser().getId());
    }
}