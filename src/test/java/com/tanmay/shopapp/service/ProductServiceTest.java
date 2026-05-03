package com.tanmay.shopapp.service;

import com.tanmay.shopapp.entity.Category;
import com.tanmay.shopapp.entity.Product;
import com.tanmay.shopapp.entity.ProductCategoryDTO;
import com.tanmay.shopapp.repository.ProductRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

public class ProductServiceTest {

    @Mock
    private ProductRepository productRepository;

    @InjectMocks
    private ProductService productService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void testGetAllProducts() {
        Category cat = new Category("Electronics", "Gadgets");
        Product p1 = new Product("Headphones", 2999.0, 10, cat);
        Product p2 = new Product("Keyboard", 1499.0, 20, cat);
        when(productRepository.findAll()).thenReturn(Arrays.asList(p1, p2));

        List<Product> result = productService.getAllProducts();
        assertEquals(2, result.size());
        verify(productRepository, times(1)).findAll();
    }

    @Test
    void testGetProductById() {
        Category cat = new Category("Books", "Reading");
        Product p = new Product("Clean Code", 749.0, 15, cat);
        p.setId(1L); // manually set for mock
        when(productRepository.findById(1L)).thenReturn(Optional.of(p));

        Optional<Product> result = productService.getProductById(1L);
        assertTrue(result.isPresent());
        assertEquals("Clean Code", result.get().getName());
    }

    @Test
    void testSaveProduct() {
        Category cat = new Category("Sports", "Equipment");
        Product p = new Product("Cricket Bat", 899.0, 5, cat);
        when(productRepository.save(p)).thenReturn(p);

        Product saved = productService.saveProduct(p);
        assertNotNull(saved);
        assertEquals("Cricket Bat", saved.getName());
    }

    @Test
    void testGetProductsWithCategory() {
        ProductCategoryDTO dto = new ProductCategoryDTO("Headphones", 2999.0, 10, "Electronics");
        when(productRepository.findAllProductsWithCategory()).thenReturn(List.of(dto));

        List<ProductCategoryDTO> result = productService.getProductsWithCategory();
        assertEquals(1, result.size());
        assertEquals("Electronics", result.get(0).getCategoryName());
    }
}
