CREATE DATABASE IF NOT EXISTS shop_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE shop_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('USER') NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    image_url VARCHAR(500),
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

create table IF NOT EXISTS products_categories (
    product_id INT NOT NULL,
    category_id INT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id),
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total DECIMAL(10,2) NOT NULL CHECK (total > 0),
    status ENUM('в ожидании', 'отправлен', 'получен', 'отменен') NOT NULL DEFAULT 'в ожидании',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_snapshot DECIMAL(10, 2) NOT NULL CHECK (price_snapshot > 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);

INSERT INTO categories (name) VALUES
('Электроника'),
('Одежда'),
('Книги'),
('Спорт'),
('Дом'),
('Здоровье');

INSERT INTO products (name, description, price, stock_quantity, image_url) VALUES
('Смартфон', 'Флагманский смартфон Samsung с AMOLED-дисплеем.',
 79999.00, 25, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500'),
('Беспроводные наушники', 'Наушники с активным шумоподавлением.',
 9999.00, 40, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500'),
('Ноутбук', 'Ноутбук с Intel Core i7.',
94999.00, 12, 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500'),
('Кроссовки','Беговые кроссовки с амортизацией.',
 4999.00, 60, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500'),
('Куртка', 'Осенняя куртка.',
 14999.00, 35, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=500'),
('Джинсы Classic', 'Классические джинсы slim fit.',
 4999.00, 80, 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=500'),
('«Чистый код» — Роберт Мартин',
 'Книга о принципах написания чистого кода.',
 590.00, 50, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500'),
('«Мастер и Маргарита» — М. Булгаков', 'Классика отечественной литературы.',
 490.00, 70, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500'),
('Велосипед', 'Городской велосипед c алюминиевой рамой.',
 32999.00, 10, 'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=500'),
('Робот-пылесос', 'Умный робот-пылесос.',
 24999.00, 8, 'https://images.unsplash.com/photo-1590164409291-450e859ccb87?w=500'),
('Электрическая зубная щётка', 'Ультразвуковая щётка.',
 3999.00, 25, 'https://images.unsplash.com/photo-1520013573795-38516d2661e4?w=500');

INSERT INTO products_categories (product_id, category_id)
SELECT p.id, c.id FROM products p, categories c WHERE
  (p.name = 'Смартфон' AND c.name = 'Электроника') OR
  (p.name = 'Беспроводные наушники' AND c.name = 'Электроника') OR
  (p.name = 'Ноутбук' AND c.name = 'Электроника') OR
  (p.name = 'Кроссовки' AND c.name = 'Одежда') OR
  (p.name = 'Кроссовки' AND c.name = 'Спорт') OR
  (p.name = 'Куртка' AND c.name = 'Одежда') OR
  (p.name = 'Джинсы Classic' AND c.name = 'Одежда') OR
  (p.name = '«Чистый код» — Роберт Мартин' AND c.name = 'Книги') OR
  (p.name = '«Мастер и Маргарита» — М. Булгаков' AND c.name = 'Книги') OR
  (p.name = 'Велосипед' AND c.name = 'Спорт') OR
  (p.name = 'Робот-пылесос' AND c.name = 'Дом') OR
  (p.name = 'Робот-пылесос' AND c.name = 'Электроника') OR
  (p.name = 'Электрическая зубная щётка' AND c.name = 'Здоровье') OR
  (p.name = 'Электрическая зубная щётка' AND c.name = 'Электроника');