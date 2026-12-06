package com.marquetapage.Backend.controllers;

import com.marquetapage.Backend.dto.response.TokenResponse;
import com.marquetapage.Backend.dto.request.LoginRequest;
import com.marquetapage.Backend.dto.request.RegisterRequest;
import com.marquetapage.Backend.dto.response.UserResponse;
import com.marquetapage.Backend.services.AuthService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    private final AuthService auth;

    public AuthController(AuthService auth) {
        this.auth = auth;
    }

    @PostMapping("/register")
    @ResponseStatus(HttpStatus.CREATED)
    public UserResponse register(@Valid @RequestBody RegisterRequest request) {
        return auth.register(request);
    }

    @PostMapping("/login")
    public TokenResponse login(@Valid @RequestBody LoginRequest request) {
        return auth.login(request);
    }

    @GetMapping("/me")
    public UserResponse me(@AuthenticationPrincipal Jwt token) {
        String subject = token.getSubject();
        assert subject != null;
        return auth.findById(Long.valueOf(subject));
    }
}