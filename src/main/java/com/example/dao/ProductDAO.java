package com.example.dao;

import com.example.beans.Product;

import java.util.List;

public interface ProductDAO {
    List<Product> getAll(int page);

    List<Product> getByCategoryId(int categoryId, int page);

    Product getById(int productId);

    int countAll();

    int countByCategory(int categoryId);

    int getPageSize();
}
