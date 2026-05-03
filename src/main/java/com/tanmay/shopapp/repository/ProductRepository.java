package com.tanmay.shopapp.repository;

import com.tanmay.shopapp.entity.Product;
import com.tanmay.shopapp.entity.ProductCategoryDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {

    // Custom inner join query between Product and Category
    @Query("SELECT new com.tanmay.shopapp.entity.ProductCategoryDTO(p.name, p.price, p.stock, c.name) " +
           "FROM Product p INNER JOIN p.category c")
    List<ProductCategoryDTO> findAllProductsWithCategory();
}
