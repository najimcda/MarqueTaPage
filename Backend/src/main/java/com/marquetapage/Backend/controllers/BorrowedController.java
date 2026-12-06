package com.marquetapage.Backend.controllers;

import com.marquetapage.Backend.dto.request.BorrowedRequest;
import com.marquetapage.Backend.dto.response.BorrowedResponse;
import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.services.interfaces.IBorrowedService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/borrowed")
@RequiredArgsConstructor
public class BorrowedController {
    private final IBorrowedService service;

    @GetMapping
    public List<BorrowedResponse> getCollection() {
        return service.getCollection().stream().map(this::toResponse).toList();
    }

    // Alertes : emprunts non rendus dont l'échéance est proche ou dépassée.
    // Doit rester AVANT "/{id}".
    @GetMapping("/upcoming")
    public List<BorrowedResponse> upcoming() {
        return service.upcoming().stream().map(this::toResponse).toList();
    }

    @GetMapping("/{id}")
    public BorrowedResponse get(@PathVariable Long id) {
        return toResponse(service.get(id));
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public BorrowedResponse create(@Valid @RequestBody BorrowedRequest request) {
        return toResponse(service.create(request));
    }

    @PutMapping("/{id}")
    public BorrowedResponse update(@PathVariable Long id,
                                   @Valid @RequestBody BorrowedRequest request) {
        return toResponse(service.update(id, request));
    }

    @PostMapping("/{id}/return")
    public BorrowedResponse giveBack(@PathVariable Long id) {
        return toResponse(service.giveBack(id));
    }

    private BorrowedResponse toResponse(Borrowed b) {
        return new BorrowedResponse(b.getId(), b.getTitle(), b.getAuthor(),
                b.getBorrowDate(), b.getDueDate(), b.getReturnDate(),
                b.getStatus(), b.getUser().getId());
    }
}