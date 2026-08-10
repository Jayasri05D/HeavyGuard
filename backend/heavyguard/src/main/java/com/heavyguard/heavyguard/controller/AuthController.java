package com.heavyguard.heavyguard.controller;

import com.heavyguard.heavyguard.dto.AuthResponse;
import com.heavyguard.heavyguard.dto.LoginRequest;
import com.heavyguard.heavyguard.dto.RegisterRequest;
import com.heavyguard.heavyguard.service.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@CrossOrigin(origins = "*")
public class AuthController {

    private final AuthService authService;

    @PostMapping("/register")
    public AuthResponse register(
            @RequestBody RegisterRequest request) {

        return authService.register(request);
    }

    @PostMapping("/login")
    public AuthResponse login(
            @RequestBody LoginRequest request) {

        return authService.login(request);
    }

}