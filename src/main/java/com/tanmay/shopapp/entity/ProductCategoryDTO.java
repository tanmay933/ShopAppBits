package com.tanmay.shopapp.entity;

public class ProductCategoryDTO {
    private String productName;
    private Double price;
    private Integer stock;
    private String categoryName;

    public ProductCategoryDTO(String productName, Double price, Integer stock, String categoryName) {
        this.productName = productName;
        this.price = price;
        this.stock = stock;
        this.categoryName = categoryName;
    }

    public String getProductName() { return productName; }
    public Double getPrice() { return price; }
    public Integer getStock() { return stock; }
    public String getCategoryName() { return categoryName; }
}
