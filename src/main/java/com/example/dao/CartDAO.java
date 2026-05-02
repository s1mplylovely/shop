package com.example.dao;

import com.example.beans.CartItem;

import java.util.List;

public interface CartDAO {
    boolean addOrUpdate(int userId, int productId, int quantity);

    boolean removeFromCart(int userId, int productId);

    List<CartItem> getByUserId(int userId);

    CartItem getByUserAndProduct(int userId, int productId);

    boolean clearCart(int userId);

    int countItems(int userId);
}
