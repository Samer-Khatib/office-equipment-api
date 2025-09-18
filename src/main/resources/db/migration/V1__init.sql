CREATE TABLE customers (
                           id SERIAL PRIMARY KEY,
                           name VARCHAR(255) NOT NULL,
                           phone VARCHAR(20) NOT NULL,
                           email VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE addresses (
                           id SERIAL PRIMARY KEY,
                           customer_id INT NOT NULL,
                           street VARCHAR(255) NOT NULL,
                           city VARCHAR(255) NOT NULL,
                           country VARCHAR(255) NOT NULL,
                           FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE products (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(255) NOT NULL,
                          description TEXT,
                          price DECIMAL(10,2) NOT NULL,
                          status VARCHAR(50) NOT NULL,
                          quantity INT NOT NULL
);

CREATE TABLE orders (
                        id SERIAL PRIMARY KEY,
                        customer_id INT NOT NULL,
                        shipping_address_id INT NOT NULL,
                        shipping_charge DECIMAL(10,2) NOT NULL,
                        total_price DECIMAL(10,2) NOT NULL,
                        shipped BOOLEAN DEFAULT FALSE,
                        FOREIGN KEY (customer_id) REFERENCES customers(id),
                        FOREIGN KEY (shipping_address_id) REFERENCES addresses(id)
);

CREATE TABLE order_products (
                                order_id INT NOT NULL,
                                product_id INT NOT NULL,
                                quantity INT NOT NULL,
                                PRIMARY KEY (order_id, product_id),
                                FOREIGN KEY (order_id) REFERENCES orders(id),
                                FOREIGN KEY (product_id) REFERENCES products(id)
);
