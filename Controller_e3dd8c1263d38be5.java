package com.example.demo;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class Controller_e3dd8c1263d38be5 {

    @GetMapping("/hello")
    public String hello() {
        return "Hello, World!";
    }
}
