package lipunmyynti.ticketguru.controller;

import java.util.Map;

import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {

    @GetMapping("/api/me")
    public Map<String, String> currentUser(Authentication authentication) {

        return Map.of(
            "username", authentication.getName()
        );
    }
}