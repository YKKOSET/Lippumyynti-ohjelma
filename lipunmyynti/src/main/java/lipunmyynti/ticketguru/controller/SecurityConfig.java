package lipunmyynti.ticketguru.controller;

import java.util.List;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authorization.AuthorizationDecision;
import org.springframework.security.authorization.AuthorizationManager;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.access.intercept.RequestAuthorizationContext;
import org.springframework.security.config.Customizer;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.web.cors.CorsConfiguration;

@Configuration
@EnableMethodSecurity(securedEnabled = true)

public class SecurityConfig {

        @Bean
        public CorsConfigurationSource corsConfigurationSource() {
                CorsConfiguration config = new CorsConfiguration();
                config.setAllowedOrigins(
                                List.of("http://localhost:5173"));
                config.setAllowedMethods(
                                List.of("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"));
                config.setAllowedHeaders(
                                List.of("Content-Type", "Accept", "Authorization"));
                config.setAllowCredentials(true);
                UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
                source.registerCorsConfiguration("/**", config);

                return source;
        }

        @Bean
        public SecurityFilterChain configure(HttpSecurity http) throws Exception {
                http
                                .cors(Customizer.withDefaults())
                                .csrf(csrf -> csrf.disable())
                                .authorizeHttpRequests(authorize -> authorize
                                                .requestMatchers("/css/**").permitAll()
                                                .requestMatchers("/h2-console/**").permitAll()

                                                // Kaikkien kirjautumistilan tarkistus
                                                .requestMatchers(HttpMethod.GET, "/api/me").authenticated()
                                                // Kaikki voivat nähdä tapahtumat
                                                .requestMatchers(HttpMethod.GET, "/api/tapahtumat").permitAll()

                                                // Järjestäjien tiedot vain ADMIN
                                                .requestMatchers(HttpMethod.GET, "/api/jarjestajat", "/api/jarjestajat/**")
                                                .hasAuthority("ADMIN")

                                                // USER (myös MYYJA) ja ADMIN voivat hakea ja tarkistaa liput
                                                .requestMatchers(HttpMethod.GET, "/api/liput", "/api/liput/**")
                                                .hasAnyAuthority("ADMIN", "USER")

                                                // Myyntitilan muuttaminen vain ADMIN ja MYYJA
                                                // (oltava ennen yleisempää PATCH /api/** -sääntöä)
                                                .requestMatchers(HttpMethod.PATCH, "/api/liput/*/ostettu",
                                                                "/api/liput/*/ostamaton")
                                                .access(adminTaiMyyja())

                                                // USER (myös MYYJA) ja ADMIN voivat merkitä lipun käytetyksi
                                                .requestMatchers(HttpMethod.PATCH, "/api/liput/*/kaytetty",
                                                                "/api/liput/*/kayttamaton")
                                                .hasAnyAuthority("ADMIN", "USER")

                                                // Ostohistoria: vain ADMIN ja MYYJA (myös yksittäinen osto)
                                                .requestMatchers(HttpMethod.GET, "/api/ostot", "/api/ostot/**")
                                                .access(adminTaiMyyja())

                                                // Myynti: vain ADMIN ja MYYJA
                                                .requestMatchers(HttpMethod.POST, "/api/liput", "/api/ostot")
                                                .access(adminTaiMyyja())

                                                // Tietojen muuttaminen vain ADMIN
                                                .requestMatchers(HttpMethod.PUT, "/api/**")
                                                .hasAuthority("ADMIN")
                                                .requestMatchers(HttpMethod.POST, "/api/**")
                                                .hasAuthority("ADMIN")
                                                .requestMatchers(HttpMethod.DELETE, "/api/**")
                                                .hasAuthority("ADMIN")
                                                .requestMatchers(HttpMethod.PATCH, "/api/**")
                                                .hasAuthority("ADMIN")

                                                // Kaikki muut API-pyynnöt vaativat kirjautumisen
                                                .anyRequest().authenticated())

                                // .httpBasic(Customizer.withDefaults()) // Postman's login. Kommentoitu pois,
                                // jotta selain ei anna backendin kirjautumista reactin kirjautumislomakkeen
                                // päälle.
                                // jos testaat postmanilla, ota kommentti siksi aikaa pois.

                                .headers(headers -> headers.frameOptions(frameOptions -> frameOptions
                                                .disable())) // h2-console

                                .formLogin(formlogin -> formlogin
                                                .loginProcessingUrl("/login")
                                                .successHandler((request, response, authentication) -> {
                                                        response.setStatus(200);
                                                })
                                                .failureHandler((request, response, exception) -> {
                                                        response.setStatus(401);
                                                })
                                                .permitAll())
                                .logout(logout -> logout
                                                .permitAll());

                return http.build();
        }

        // ADMIN tunnistetaan roolista. MYYJA tunnistetaan käyttäjätunnuksesta,
        // koska sen rooli tietokannassa on USER (ks. Dokumentaatio.md).
        private static AuthorizationManager<RequestAuthorizationContext> adminTaiMyyja() {
                return (authentication, context) -> {
                        Authentication kayttaja = authentication.get();
                        boolean onAdmin = kayttaja.getAuthorities().stream()
                                        .anyMatch(oikeus -> "ADMIN".equals(oikeus.getAuthority()));
                        boolean onMyyja = "MYYJA".equals(kayttaja.getName());
                        return new AuthorizationDecision(onAdmin || onMyyja);
                };
        }

        @Bean
        public PasswordEncoder passwordEncoder() {
                return new BCryptPasswordEncoder();
        }
}