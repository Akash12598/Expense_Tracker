package com.example.demo.Entity;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.validation.constraints.NotBlank;

@Entity
public class Users {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private int id;
    @NotBlank(message = "USERNAME REQUIRED")
    private String username;
    @NotBlank(message = "PASSWORD REQUIRED")
    private String password;
    @NotBlank(message = "EMAIL REQUIRED")
    private String email;
    @NotBlank(message = "FULLNAME REQUIRED")
    private String fullname;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() 
    { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() 
    { return password; 
    }
    public void setPassword(String password) 
    
    { this.password = password;
    }

    public String getEmail() { return email; 
    }
    public void setEmail(String email)
    { this.email = email; 
    }

    public String getFullname() { return fullname;
    }
    public void setFullname(String fullname) 
    { this.fullname = fullname; 
    }
    //^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]+$
}