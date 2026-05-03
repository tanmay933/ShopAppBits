package com.tanmay.shopapp;

import com.tanmay.shopapp.entity.Category;
import com.tanmay.shopapp.entity.Product;
import com.tanmay.shopapp.repository.CategoryRepository;
import com.tanmay.shopapp.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataInitializer {

    @Bean
    CommandLineRunner initData(CategoryRepository categoryRepo, ProductRepository productRepo) {
        return args -> {
            Category electronics = categoryRepo.save(new Category("Electronics", "Gadgets and devices"));
            Category clothing = categoryRepo.save(new Category("Clothing", "Apparel and fashion"));
            Category food = categoryRepo.save(new Category("Food", "Groceries and snacks"));
            Category sports = categoryRepo.save(new Category("Sports", "Sporting equipment"));
            Category books = categoryRepo.save(new Category("Books", "Educational and fiction books"));
            Category furniture = categoryRepo.save(new Category("Furniture", "Home and office furniture"));
            Category beauty = categoryRepo.save(new Category("Beauty", "Skincare and cosmetics"));
            Category toys = categoryRepo.save(new Category("Toys", "Kids toys and games"));
            Category automotive = categoryRepo.save(new Category("Automotive", "Car parts and accessories"));
            Category stationery = categoryRepo.save(new Category("Stationery", "Office and school supplies"));

            productRepo.save(new Product("Wireless Headphones", 2999.99, 50, electronics));
            productRepo.save(new Product("Denim Jacket", 1499.00, 30, clothing));
            productRepo.save(new Product("Protein Bar Pack", 599.00, 100, food));
            productRepo.save(new Product("Cricket Bat", 899.00, 20, sports));
            productRepo.save(new Product("Clean Code Book", 749.00, 40, books));
            productRepo.save(new Product("Office Chair", 8999.00, 15, furniture));
            productRepo.save(new Product("Moisturiser SPF50", 399.00, 60, beauty));
            productRepo.save(new Product("LEGO Set", 1299.00, 25, toys));
            productRepo.save(new Product("Car Phone Mount", 349.00, 80, automotive));
            productRepo.save(new Product("Notebook Set", 199.00, 120, stationery));
        };
    }
}
