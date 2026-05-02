package com.example.dao;

import com.example.beans.User;

public interface UserDAO {
    boolean register(String name, String email, String password_hash);

    User findByEmail(String email);

    User findById(int id);

    boolean existsByEmail(String email);
}
