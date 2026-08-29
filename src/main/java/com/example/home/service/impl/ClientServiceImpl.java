package com.example.home.service.impl;

import com.example.home.model.Client;
import com.example.home.repository.ClientRepository;
import com.example.home.service.ClientService;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ClientServiceImpl implements ClientService {
    private final ClientRepository clientRepository;
    public ClientServiceImpl(ClientRepository clientRepository) { this.clientRepository = clientRepository; }

    @Override
    public Client saveClient(Client client) { return clientRepository.save(client); }

    @Override
    public Client login(String username, String password) {
        return clientRepository.findByUsernameAndPassword(username, password).orElse(null);
    }

    @Override
    public List<Client> getAllClients() { return clientRepository.findAll(); }

    @Override
    public Client getClientById(Long id) { return clientRepository.findById(id).orElse(null); }

    @Override
    public Client findByUsername(String username) { return clientRepository.findByUsername(username).orElse(null); }

    @Override
    public Client findByEmail(String email) { return clientRepository.findByEmail(email).orElse(null); }

    @Override
    public void deleteClient(Long id) { clientRepository.deleteById(id); }
}
