package com.example.demo.Controllers;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.Entity.Expense;
import com.example.demo.Entity.Users;
import com.example.demo.Servicefiles.ExpenseService;


@Controller
public class ExpenseController {

    @Autowired
    ExpenseService es;

    @GetMapping("/addExpense")
    public String addExpensePage(HttpSession session) {
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/";
        }
        return "AddExpense";
    }

    @PostMapping("/saveExpense")
    public String saveExpense(Expense expense, HttpSession session) {
        Users user = (Users) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/";
        expense.setUsername(user.getUsername());
        es.saveExpense(expense);
        return "redirect:/expenseList";
    }

    @GetMapping("/expenseList")
    public String expenseList(Model model, HttpSession session) {
        Users user = (Users) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/";
        model.addAttribute("expenses", es.getExpensesByUsername(user.getUsername()));
        model.addAttribute("username", user.getFullname());
        return "ExpenseList";
    }
    @GetMapping("/editExpense")
    public String editExpense(@RequestParam("id") int id, Model model, HttpSession session) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/";
        Expense expense = es.getExpenseById(id);
        model.addAttribute("expense", expense);
        return "EditExpense";
    }

    @PostMapping("/updateExpense")
    public String updateExpense(Expense expense, HttpSession session) {
        Users user = (Users) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/";
        expense.setUsername(user.getUsername()); // username set karna zaroori hai
        es.updateExpense(expense);
        return "redirect:/expenseList";
    }
}