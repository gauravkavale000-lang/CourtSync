package com.example.home.service;

import com.example.home.model.Client;
import java.util.List;

public interface ClientService {
    Client saveClient(Client client);
    Client login(String username, String password);
    List<Client> getAllClients();
    Client getClientById(Long id);
    Client findByUsername(String username);
    Client findByEmail(String email);
    void deleteClient(Long id);
}
