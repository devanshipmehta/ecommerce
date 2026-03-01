package com.project.ecommerce.services;

import com.project.ecommerce.entities.User;
import com.project.ecommerce.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;

    public User createUser(User user) {
        return userRepository.save(user);
    }
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }
    public User getUserById(long id){
        return userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }

    public User updateUser(long id, User updatedUser){
        User existing = getUserById(id);
        existing.setFirstName(updatedUser.getFirstName());
        existing.setLastName(updatedUser.getLastName());
        existing.setDeliveryAddress(updatedUser.getDeliveryAddress());
        existing.setEmailId(updatedUser.getEmailId());
        existing.setPassword(updatedUser.getPassword());
        return userRepository.save(existing);
    }

    public void deleteUser(long id){
        userRepository.deleteById(id);
    }
}
