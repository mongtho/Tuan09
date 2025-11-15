package iuh.fit.se.controller;

import iuh.fit.se.model.Product;
import iuh.fit.se.service.ProductService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

@Controller
public class ProductController {

    private final ProductService service;

    public ProductController(ProductService service) {
        this.service = service;
    }

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/products")
    public String list(Model model) {
        model.addAttribute("products", service.findAll());
        return "product-list";
    }

    @GetMapping("/products/add")
    public String add(Model model) {
        model.addAttribute("product", new Product());
        return "product-add";
    }

    @PostMapping("/products/save")
    public String save(@Valid @ModelAttribute("product") Product product, BindingResult br) {
        if (br.hasErrors()) {
            return "product-add";
        }
        service.save(product);
        return "redirect:/products";
    }

    @GetMapping("/products/delete/{id}")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/products";
    }
}
