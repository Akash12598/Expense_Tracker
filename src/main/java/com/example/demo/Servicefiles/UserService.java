package com.example.demo.Servicefiles;

import com.example.demo.Entity.Users;

public interface UserService 
{
    void Register(Users e1);
    Users Login(String username, String password);
}