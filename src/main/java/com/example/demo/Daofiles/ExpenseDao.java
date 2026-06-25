package com.example.demo.Daofiles;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.Entity.Expense;
import com.example.demo.Repository.ExpenseRepository;
import com.example.demo.Servicefiles.ExpenseService;

@Service
public class ExpenseDao implements ExpenseService {

    @Autowired
    ExpenseRepository er;

    @Override
    public void saveExpense(Expense expense) {
        er.save(expense);
    }

    @Override
    public List<Expense> getAllExpenses() {
        return er.findAll();
    }

    @Override
    public List<Expense> getExpensesByUsername(String username) 
    {
        return er.findByUsername(username);
    }
    
    @Override
    public Expense getExpenseById(int id) 
    {
        return er.findById(id).orElse(null);
    }

    @Override
    public void updateExpense(Expense expense)
    {
        er.save(expense); 
    }
}