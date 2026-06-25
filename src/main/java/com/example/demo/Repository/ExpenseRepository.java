package com.example.demo.Repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.example.demo.Entity.Expense;

public interface ExpenseRepository extends JpaRepository<Expense, Integer> 
{
    List<Expense> findByUsername(String username);
}