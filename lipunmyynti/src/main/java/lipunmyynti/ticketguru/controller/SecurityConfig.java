package lipunmyynti.ticketguru.controller;

import java.util.List;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authorization.AuthorizationDecision;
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

                                                // USER ja ADMIN voivat tarkistaa liput
                                                .requestMatchers(HttpMethod.GET, "/api/liput", "/api/liput/**")
                                                .hasAnyAuthority("ADMIN", "USER")

                                                // USER ja ADMIN voivat merkitä lipun käytetyksi
                                                .requestMatchers(HttpMethod.PATCH, "/api/liput", "/api/liput/**")
                                                .hasAnyAuthority("ADMIN", "USER")

                                                // Ostohistoria: vain tunnus ADMIN ja MYYJA
                                                .requestMatchers(HttpMethod.GET, "/api/ostot")
                                                .access((authentication, context) -> new AuthorizationDecision(
                                                                authentication.get().getName().equals("ADMIN") ||
                                                                                authentication.get().getName()
                                                                                                .equals("MYYJA")))
                                                // .hasAnyAuthority("ADMIN", "MYYJA")

                                                // Myynti: vain tunnus ADMIN ja MYYJA
                                                .requestMatchers(HttpMethod.POST, "/api/liput/**")
                                                .access((authentication, context) -> new AuthorizationDecision(
                                                                authentication.get().getName().equals("ADMIN") ||
                                                                                authentication.get().getName()
                                                                                                .equals("MYYJA")))
                                                //.hasAnyAuthority("ADMIN", "MYYJA")
                                                .requestMatchers(HttpMethod.POST, "/api/ostot")
                                                .access((authentication, context) -> new AuthorizationDecision(
                                                                authentication.get().getName().equals("ADMIN") ||
                                                                                authentication.get().getName()
                                                                                                .equals("MYYJA")))
                                                //.hasAnyAuthority("ADMIN", "MYYJA")

                                                // Tietojen muuttaminen vain ADMIN
                                                .requestMatchers(HttpMethod.PUT, "/api/**")
                                                .hasAuthority("ADMIN")
                                                .requestMatchers(HttpMethod.POST, "/api/**")
                                                .hasAuthority("ADMIN")
                                                .requestMatchers(HttpMethod.DELETE, "/api/**")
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

        @Bean
        public PasswordEncoder passwordEncoder() {
                return new BCryptPasswordEncoder();
        }
}
