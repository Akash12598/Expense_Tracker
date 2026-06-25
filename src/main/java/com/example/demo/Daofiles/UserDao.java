package com.example.demo.Daofiles;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.Entity.Users;
import com.example.demo.Repository.UserRepository;
import com.example.demo.Servicefiles.UserService;

@Service
public class UserDao implements UserService
{

    @Autowired
    UserRepository Ex;

    @Override
    public void Register(Users e1)
    {
        Ex.save(e1);
    }

    @Override
    public Users Login(String username, String password)
    {
        return Ex.findByUsernameAndPassword(username, password);
    }
}