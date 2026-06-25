package com.example.demo.Entity;

import java.time.LocalDate;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.validation.constraints.NotBlank;

import org.springframework.format.annotation.DateTimeFormat;

@Entity
public class Expense
{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @NotBlank(message = "EXPENSE NAME REQUIRED")
    private String expenseName;
    @NotBlank(message = "AMOUNT REQUIRED")
    private double amount;
    @DateTimeFormat(pattern = "yyyy-MM-dd") 
    @NotBlank(message = "EXPENSE DATE REQUIRED")
    private LocalDate date;
    @NotBlank(message = "EXPENSE DESCRIPTION REQUIRED")
    private String description;
    @NotBlank(message = "NAMERNAME REQUIRED")
    private String username;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getExpenseName() {
		return expenseName;
	}
	public void setExpenseName(String expenseName) {
		this.expenseName = expenseName;
	}
	public double getAmount() {
		return amount;
	}
	public void setAmount(double amount) {
		this.amount = amount;
	}
	public LocalDate getDate() {
		return date;
	}
	public void setDate(LocalDate date) {
		this.date = date;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	@Override
	public String toString() {
		return "Expense [id=" + id + ", expenseName=" + expenseName + ", amount=" + amount + ", date=" + date
				+ ", description=" + description + ", username=" + username + "]";
	}

    
    

}