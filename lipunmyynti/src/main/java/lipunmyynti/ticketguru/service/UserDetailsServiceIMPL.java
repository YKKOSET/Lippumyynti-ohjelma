package lipunmyynti.ticketguru.service;

import org.springframework.security.core.authority.AuthorityUtils;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import lipunmyynti.ticketguru.model.AppUser;
import lipunmyynti.ticketguru.repository.UserRepository;

@Service 

public class UserDetailsServiceIMPL implements UserDetailsService {

    private final UserRepository repository;

    public UserDetailsServiceIMPL (UserRepository repository){
        this.repository = repository;
    } 


    @Override 
    public  UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
//JOS SISÄÄNKIRJAUTUMINEN EI ONNISTU: TARKISTA TERMINAALIN TULOSTUS
        System.out.println("Kirjautumisyritys: " + username);

        AppUser curruser = repository.findByUsername(username);

        if (curruser == null) {
            System.out.println("Käyttäjää ei löydy: " + username);
            throw new UsernameNotFoundException("Käyttäjää ei löydy");
        }

        System.out.println("Käyttäjä löytyi: " + curruser.getUsername());
        System.out.println("Rooli: " + curruser.getRole());

        return new org.springframework.security.core.userdetails.User(
            curruser.getUsername(),
            curruser.getPasswordHash(),
            AuthorityUtils.createAuthorityList(curruser.getRole())
        );
    }
}