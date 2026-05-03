package com.tanmay.shopapp.service;

import com.tanmay.shopapp.entity.Category;
import com.tanmay.shopapp.repository.CategoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CategoryService {

    @Autowired
    private CategoryRepository categoryRepository;

    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    public Optional<Category> getCategoryById(Long id) {
        return categoryRepository.findById(id);
    }

    public Category saveCategory(Category category) {
        try {
            return categoryRepository.save(category);
        } catch (DataIntegrityViolationException e) {
            throw new RuntimeException("Category with this name already exists.");
        }
    }

    public Category updateCategory(Long id, Category updated) {
        Category existing = categoryRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Category not found with id: " + id));
        existing.setName(updated.getName());
        existing.setDescription(updated.getDescription());
        try {
            return categoryRepository.save(existing);
        } catch (DataIntegrityViolationException e) {
            throw new RuntimeException("Category name already taken.");
        }
    }
}
