package com.heavyguard.heavyguard.service;

import com.heavyguard.heavyguard.dto.AuthResponse;
import com.heavyguard.heavyguard.dto.LoginRequest;
import com.heavyguard.heavyguard.dto.RegisterRequest;
import com.heavyguard.heavyguard.entity.Role;
import com.heavyguard.heavyguard.entity.User;
import com.heavyguard.heavyguard.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;

    private final BCryptPasswordEncoder passwordEncoder =
            new BCryptPasswordEncoder();

    public AuthResponse register(RegisterRequest request) {

        if (userRepository.existsByEmail(request.getEmail())) {
            return new AuthResponse(false, "Email already exists");
        }

        User user = User.builder()
                .fullName(request.getFullName())
                .email(request.getEmail())
                .password(passwordEncoder.encode(request.getPassword()))
                .role(Role.CITIZEN)
                .build();

        userRepository.save(user);

        return new AuthResponse(true, "Registration Successful");
    }

    public AuthResponse login(LoginRequest request) {

        User user = userRepository.findByEmail(request.getEmail())
                .orElse(null);

        if (user == null) {
            return new AuthResponse(false, "User not found");
        }

        if (!passwordEncoder.matches(
                request.getPassword(),
                user.getPassword())) {

            return new AuthResponse(false, "Incorrect Password");
        }

        return new AuthResponse(true, "Login Successful");
    }

}