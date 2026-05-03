package com.example.dao;

import com.example.beans.Order;
import com.example.beans.OrderItem;
import com.example.beans.CartItem;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrderDAOImpl implements OrderDAO {

    private final CartDAO cartDAO = new CartDAOImpl();

    @Override
    public boolean createOrder(int userId, List<CartItem> cartItems) {
        if (cartItems == null || cartItems.isEmpty()) {
            return false;
        }

        double total = cartItems.stream().mapToDouble(CartItem::getSubtotal).sum();

        String sql = "INSERT INTO orders (user_id, total) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, userId);
            pstmt.setDouble(2, total);
            pstmt.executeUpdate();

            ResultSet rs = pstmt.getGeneratedKeys();
            if (rs.next()) {
                int orderId = rs.getInt(1);
                for (CartItem item : cartItems) {
                    String sqlItem = "INSERT INTO order_items (order_id, product_id, quantity, price_snapshot) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement pstmtItem = conn.prepareStatement(sqlItem)) {
                        pstmtItem.setInt(1, orderId);
                        pstmtItem.setInt(2, item.getProductId());
                        pstmtItem.setInt(3, item.getQuantity());
                        pstmtItem.setDouble(4, item.getProductPrice());
                        pstmtItem.executeUpdate();
                    }
                }
                cartDAO.clearCart(userId);
                return true;

            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public List<Order> getOrderHistory(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next())
                orders.add(mapOrderRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        for (Order o : orders) {
            o.setItems(getOrderItems(o.getId()));
        }
        return orders;
    }

    @Override
    public Order getById(int orderId) {
        String sql = "SELECT * FROM orders WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Order o = mapOrderRow(rs);
                o.setItems(getOrderItems(o.getId()));
                return o;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> orderItems = new ArrayList<>();
        String sql = "SELECT oi.*, p.name AS product_name, p.image_url " +
                "FROM order_items oi LEFT JOIN products p ON oi.product_id = p.id " +
                "WHERE oi.order_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, orderId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next())
                orderItems.add(mapItemRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderItems;
    }

    private Order mapOrderRow(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setUserId(rs.getInt("user_id"));
        o.setTotal(rs.getDouble("total"));
        o.setStatus(rs.getString("status"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        o.setUpdatedAt(rs.getTimestamp("updated_at"));
        return o;
    }

    private OrderItem mapItemRow(ResultSet rs) throws SQLException {
        OrderItem oi = new OrderItem();
        oi.setOrderId(rs.getInt("order_id"));
        oi.setProductId(rs.getInt("product_id"));
        oi.setQuantity(rs.getInt("quantity"));
        oi.setPriceSnapshot(rs.getDouble("price_snapshot"));
        oi.setProductName(rs.getString("product_name"));
        oi.setProductImageUrl(rs.getString("image_url"));
        oi.setCreatedAt(rs.getTimestamp("created_at"));
        return oi;
    }
}