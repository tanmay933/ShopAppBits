package com.tanmay.shopapp.repository;

import com.tanmay.shopapp.entity.Category;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
public class CategoryRepositoryTest {

    @Autowired
    private CategoryRepository categoryRepository;

    @Test
    void testSaveAndFindCategory() {
        Category cat = new Category("TestCat", "Test description");
        Category saved = categoryRepository.save(cat);
        assertNotNull(saved.getId());
        assertEquals("TestCat", saved.getName());
    }

    @Test
    void testFindByName() {
        categoryRepository.save(new Category("Electronics", "Gadgets"));
        Optional<Category> found = categoryRepository.findByName("Electronics");
        assertTrue(found.isPresent());
        assertEquals("Electronics", found.get().getName());
    }

    @Test
    void testFindAll() {
        categoryRepository.save(new Category("Cat1", "Desc1"));
        categoryRepository.save(new Category("Cat2", "Desc2"));
        List<Category> all = categoryRepository.findAll();
        assertTrue(all.size() >= 2);
    }

    @Test
    void testUpdateCategory() {
        Category cat = categoryRepository.save(new Category("OldName", "OldDesc"));
        cat.setName("NewName");
        Category updated = categoryRepository.save(cat);
        assertEquals("NewName", updated.getName());
    }
}
