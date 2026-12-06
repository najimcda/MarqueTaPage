package com.marquetapage.Backend.controllers;

import com.marquetapage.Backend.dto.request.BorrowedRequest;
import com.marquetapage.Backend.entities.Borrowed;
import com.marquetapage.Backend.services.interfaces.IBorrowedService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/borrowed")
public class BorrowedController {
    private final IBorrowedService service;

    public BorrowedController(IBorrowedService service) { this.service = service; }

    @GetMapping
    public List<Borrowed> current() { return service.getCollection(); }

    @GetMapping("/{id}")
    public Borrowed get(@PathVariable Long id) { return service.get(id); }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Borrowed create(@Valid @RequestBody BorrowedRequest request) {
        return service.create(request);
    }

    @PutMapping("/{id}")
    public Borrowed update(@PathVariable Long id, @Valid @RequestBody BorrowedRequest request) {
        return service.update(id, request);
    }

    @PostMapping("/{id}/return")
    public Borrowed giveBack(@PathVariable Long id) { return service.giveBack(id); }
}