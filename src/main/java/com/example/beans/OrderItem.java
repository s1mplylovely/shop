package com.example.beans;

public class OrderItem extends Base {
    private int orderId;
    private int productId;
    private int quantity;
    private double priceSnapshot;
    // private Product product;

    public OrderItem() {
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getProductId() {
        return productId;
    }

    public void setProductId(int productId) {
        this.productId = productId;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPriceSnapshot() {
        return priceSnapshot;
    }

    public void setPriceSnapshot(double priceSnapshot) {
        this.priceSnapshot = priceSnapshot;
    }

    // public Product getProduct() {
    // return product;
    // }

    // public void setProduct(Product product) {
    // this.product = product;
    // }
}
