package com.H2.controller;

import com.H2.Entity.ProductEntity;
import com.H2.Repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class ProductController {
@Autowired
private ProductRepository repo;
    @GetMapping("/products")
   public String loadProducts (Model model){

        model.addAttribute("products", repo.findAll());
        return "data";

    }


    // Page load होगा — खाली form + table दिखेगी
    @GetMapping("/")
    public String loadPage(Model model) {
        model.addAttribute("product", new ProductEntity());
        //model.addAttribute("products", service.getAllProducts()); // table data
        return "index";
    }

    // Form submit होने पर save होगा
    @PostMapping("/save")
    public String saveProduct(@ModelAttribute("product") ProductEntity p, Model model) {
       p=repo.save(p);
        if (p.getPid()!=null) {
            model.addAttribute("msg", "Product Saved Successfully!");
        }
        model.addAttribute("product", new ProductEntity());
//        model.addAttribute("products", service.getAllProducts()); // updated table
        return "index";
    }
}