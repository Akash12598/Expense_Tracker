package com.example.demo.Servicefiles;

import java.util.List;
import com.example.demo.Entity.Expense;

public interface ExpenseService {
    void saveExpense(Expense expense);
    List<Expense> getAllExpenses();
    List<Expense> getExpensesByUsername(String username);
    Expense getExpenseById(int id);      
    void updateExpense(Expense expense);
    
}