CREATE Table roles(
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE
)

CREATE TABLE users(
    user_id int PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    login VARCHAR(100) UNIQUE,
    password_hash TEXT,
    role_id int REFERENCES roles(role_id)
)

CREATE Table categories(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE
)

CREATE Table manufacturers(
    manufacturer_id INT PRIMARY KEY,
    manufacturer_name VARCHAR(150) UNIQUE
)

CREATE TABLE products(
    product_id int PRIMARY KEY,
    product_name VARCHAR(250),
    category_id int REFERENCES categories(category_id),
    manufacturer_id int REFERENCES manufacturers(manufacturer_id),
    subcategory VARCHAR(100),
    description TEXT,
    composition TEXT,
    image_path VARCHAR(255),
    price NUMERIC(10,2)
)

CREATE Table sizes(
    size_id INT PRIMARY KEY,
    size_value VARCHAR(10) UNIQUE
)

CREATE Table stock_items(
    stock_item_id INT PRIMARY KEY,
    product_id int REFERENCES products(product_id),
    size_id int REFERENCES sizes(size_id),
    quantity_aviable int
)

CREATE Table orders(
    order_id INT PRIMARY KEY,
    order_date DATE,
    user_id int REFERENCES users(user_id)
)

CREATE TABLE order_items(
    order_item_id int PRIMARY KEY,
    order_id int REFERENCES orders(order_id),
    stock_item_id int REFERENCES stock_items(stock_item_id),
    quantity int,
    unit_price NUMERIC(10,2)
)

