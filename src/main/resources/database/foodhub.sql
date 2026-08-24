DROP DATABASE IF EXISTS foodhub_db;
CREATE DATABASE foodhub_db;
USE foodhub_db;

-- 1. users
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    address TEXT NOT NULL,
    role VARCHAR(20) DEFAULT 'CUSTOMER',
    is_active BOOLEAN DEFAULT TRUE,
    wallet_balance DOUBLE DEFAULT 0.0,
    reward_points INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
) ENGINE=InnoDB;

-- 1b. wallet_transactions
CREATE TABLE wallet_transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    amount DOUBLE NOT NULL,
    type VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;


-- 2. admins
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3. categories
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    image VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

-- 4. food_items
CREATE TABLE food_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    ingredients TEXT,
    price DECIMAL(10,2) NOT NULL,
    category_id INT NOT NULL,
    image VARCHAR(500),
    is_veg BOOLEAN DEFAULT TRUE,
    is_available BOOLEAN DEFAULT TRUE,
    rating DECIMAL(2,1) DEFAULT 0.0,
    admin_id INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT,
    FOREIGN KEY (admin_id) REFERENCES admins(id) ON DELETE CASCADE,
    INDEX idx_category (category_id),
    INDEX idx_available (is_available),
    INDEX idx_name (name),
    INDEX idx_admin (admin_id)
) ENGINE=InnoDB;

-- 5. cart
CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. cart_items
CREATE TABLE cart_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cart_id INT NOT NULL,
    food_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    FOREIGN KEY (cart_id) REFERENCES cart(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE CASCADE,
    UNIQUE KEY uk_cart_food (cart_id, food_id),
    INDEX idx_cart (cart_id)
) ENGINE=InnoDB;

-- 7. addresses
CREATE TABLE addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address_line TEXT NOT NULL,
    city VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    address_id INT,
    subtotal DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    delivery_charge DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    tax DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    total DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    payment_method VARCHAR(30) DEFAULT 'CASH_ON_DELIVERY',
    coupon_code VARCHAR(30) DEFAULT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (address_id) REFERENCES addresses(id),
    INDEX idx_user (user_id),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB;

-- 9. order_items
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    food_id INT,
    food_name VARCHAR(100) NOT NULL,
    food_price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    item_total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 10. coupons
CREATE TABLE coupons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(30) NOT NULL UNIQUE,
    description VARCHAR(255),
    discount_percent INT NOT NULL,
    max_discount DECIMAL(10,2) DEFAULT 500.00,
    min_order_amount DECIMAL(10,2) DEFAULT 100.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 11. reviews
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    food_id INT NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE CASCADE,
    INDEX idx_food_review (food_id)
) ENGINE=InnoDB;

-- SAMPLE DATA

-- Admin (BCrypt hashed password for 'Admin@123'):
INSERT INTO admins (name, email, password_hash) VALUES
('Admin', 'admin@foodhub.com', '$2a$10$fJAnff.X6EKt9XQlUzYaJOOHl28/fbCSE0Pxh0Gl89PXHI4ay.kjC');

-- Test Customer (BCrypt hashed password for 'Customer@123'):
INSERT INTO users (name, email, phone, password_hash, address, role) VALUES
('John Doe', 'customer@foodhub.com', '9876543210', '$2a$10$Oeq3pKCsue703QC8LSg1RuWRxreetMnKrh1BL4MPTaM6AZdITt8Tu', '123 Main Street, Bangalore', 'CUSTOMER');

-- Categories
INSERT INTO categories (name, description, image, is_active) VALUES
('Pizza', 'Authentic Italian style pizzas baked to perfection', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=800&q=80', true),
('Burgers', 'Juicy, cheesy burgers with fresh buns and veggies', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80', true),
('Biryani', 'Aromatic rice layered with tender meat or vegetables', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=800&q=80', true),
('South Indian', 'Traditional South Indian delicacies', 'https://images.unsplash.com/photo-1630383249896-424e482df921?auto=format&fit=crop&w=800&q=80', true),
('North Indian', 'Rich and spicy North Indian curries and breads', 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=800&q=80', true),
('Chinese', 'Indo-Chinese style noodles, rice, and appetizers', 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=800&q=80', true),
('Desserts', 'Sweet treats to complete your meal', 'https://images.unsplash.com/photo-1551024601-bec78aea704b?auto=format&fit=crop&w=800&q=80', true),
('Beverages', 'Refreshing hot and cold drinks', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=800&q=80', true),
('Meals', 'Wholesome full meals and thalis', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=800&q=80', true),
('Snacks', 'Quick bites and street food favorites', 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80', true);

-- Food Items
INSERT INTO food_items (name, description, ingredients, price, category_id, image, is_veg, is_available, rating) VALUES
('Margherita Pizza', 'Classic delight with 100% real mozzarella cheese.', 'Pizza dough, Mozzarella, Tomato sauce, Basil, Olive oil', 249.00, 1, 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?auto=format&fit=crop&w=800&q=80', true, true, 4.5),
('Farmhouse Pizza', 'Delicious mix of onion, capsicum, tomato, and mushrooms.', 'Pizza dough, Mozzarella, Onion, Capsicum, Tomato, Mushrooms', 349.00, 1, 'https://images.unsplash.com/photo-1534308983496-4fabb1a015ee?auto=format&fit=crop&w=800&q=80', true, true, 4.3),
('Paneer Pizza', 'Loaded with paneer tikka and spicy sauce.', 'Pizza dough, Mozzarella, Paneer, Tikka masala, Onion, Capsicum', 299.00, 1, 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=800&q=80', true, true, 4.2),
('Classic Chicken Burger', 'Juicy chicken patty with fresh crisp lettuce and mayo.', 'Burger bun, Chicken patty, Lettuce, Mayonnaise, Tomato', 179.00, 2, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80', false, true, 4.4),
('Veg Burger', 'Crispy potato and mixed veg patty with fresh veggies.', 'Burger bun, Veg patty, Lettuce, Tomato, Onion, Mayo', 129.00, 2, 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80', true, true, 4.1),
('Cheese Burger', 'Signature chicken burger with extra melting cheese.', 'Burger bun, Chicken patty, Cheese slices, Lettuce, Tomato', 199.00, 2, 'https://images.unsplash.com/photo-1550317138-10000687a72b?auto=format&fit=crop&w=800&q=80', false, true, 4.5),
('Chicken Biryani', 'Richly flavored aromatic rice layered with marinated chicken.', 'Basmati rice, Chicken, Biryani masala, Yogurt, Onions, Spices', 299.00, 3, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=800&q=80', false, true, 4.7),
('Mutton Biryani', 'Tender pieces of mutton cooked with fragrant basmati rice.', 'Basmati rice, Mutton, Spices, Saffron, Ghee, Onions', 399.00, 3, 'https://images.unsplash.com/photo-1642821373181-696a54913e93?auto=format&fit=crop&w=800&q=80', false, true, 4.6),
('Veg Biryani', 'Aromatic rice layered with fresh vegetables and spices.', 'Basmati rice, Mixed vegetables, Biryani masala, Ghee', 199.00, 3, 'https://images.pexels.com/photos/35287417/pexels-photo-35287417.jpeg', true, true, 4.2),
('Masala Dosa', 'Crispy rice crepe filled with spiced potato curry.', 'Rice batter, Potato, Onion, Spices, Oil', 99.00, 4, 'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?auto=format&fit=crop&w=800&q=80', true, true, 4.5),
('Idli Sambar', 'Soft steamed rice cakes served with lentil soup.', 'Rice batter, Lentils, Tamarind, Vegetables, Spices', 79.00, 4, 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=800&q=80', true, true, 4.3),
('Medu Vada', 'Crispy deep fried lentil donuts served with chutney.', 'Urad dal, Onion, Green chilies, Oil', 69.00, 4, 'https://images.pexels.com/photos/37421009/pexels-photo-37421009.jpeg', true, true, 4.2),
('Uttapam', 'Thick rice pancake topped with chopped vegetables.', 'Rice batter, Onion, Tomato, Green chilies', 89.00, 4, 'https://images.pexels.com/photos/38201893/pexels-photo-38201893.png', true, true, 4.1),
('Paneer Butter Masala', 'Cottage cheese cooked in a rich tomato and butter gravy.', 'Paneer, Tomatoes, Butter, Cream, Spices', 249.00, 5, 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?auto=format&fit=crop&w=800&q=80', true, true, 4.6),
('Butter Naan', 'Soft and fluffy Indian flatbread brushed with butter.', 'Refined flour, Yeast, Butter, Milk', 49.00, 5, 'https://images.pexels.com/photos/28125427/pexels-photo-28125427.jpeg', true, true, 4.4),
('Chole Bhature', 'Spicy chickpea curry served with fried bread.', 'Chickpeas, Refined flour, Spices, Oil, Onion', 149.00, 5, 'https://images.pexels.com/photos/36388454/pexels-photo-36388454.jpeg', true, true, 4.5),
('Veg Fried Rice', 'Wok tossed rice with mixed vegetables and soy sauce.', 'Rice, Mixed vegetables, Soy sauce, Garlic, Oil', 159.00, 6, 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=800&q=80', true, true, 4.2),
('Chicken Fried Rice', 'Flavorful fried rice cooked with tender chicken pieces.', 'Rice, Chicken, Egg, Soy sauce, Vegetables', 199.00, 6, 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=800&q=80', false, true, 4.4),
('Hakka Noodles', 'Stir fried noodles with crunchy vegetables.', 'Noodles, Cabbage, Carrot, Capsicum, Soy sauce', 149.00, 6, 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=800&q=80', true, true, 4.3),
('Veg Manchurian', 'Deep fried vegetable balls in spicy soy gravy.', 'Mixed vegetables, Corn flour, Soy sauce, Garlic, Ginger', 169.00, 6, 'https://images.unsplash.com/photo-1525755662778-989d0524087e?auto=format&fit=crop&w=800&q=80', true, true, 4.1),
('Gulab Jamun', 'Deep fried milk solid dumplings soaked in sugar syrup.', 'Khoya, Sugar, Cardamom, Rose water, Ghee', 99.00, 7, 'https://images.pexels.com/photos/11887844/pexels-photo-11887844.jpeg', true, true, 4.6),
('Ice Cream Sundae', 'Mixed ice cream scoops with chocolate syrup and nuts.', 'Ice cream, Chocolate syrup, Nuts, Cherry', 149.00, 7, 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=800&q=80', true, true, 4.4),
('Chocolate Cake', 'Rich and moist chocolate slice with fudge frosting.', 'Flour, Cocoa powder, Sugar, Butter, Eggs', 199.00, 7, 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80', true, true, 4.5),
('Fresh Lime Soda', 'Refreshing sweet and salty lime cooler.', 'Lemon, Soda, Sugar, Black salt, Mint', 59.00, 8, 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&w=800&q=80', true, true, 4.2),
('Cold Coffee', 'Creamy blended iced coffee beverage.', 'Coffee, Milk, Sugar, Ice, Vanilla ice cream', 129.00, 8, 'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=800&q=80', true, true, 4.5),
('Mango Lassi', 'Sweet yogurt drink blended with ripe mangoes.', 'Yogurt, Mango pulp, Sugar, Cardamom', 89.00, 8, 'https://images.unsplash.com/photo-1546173159-315724a31696?auto=format&fit=crop&w=800&q=80', true, true, 4.3),
('South Indian Meals', 'Traditional platter with rice, sambar, rasam, and veggies.', 'Rice, Lentils, Tamarind, Vegetables, Spices', 199.00, 9, 'https://images.pexels.com/photos/5410418/pexels-photo-5410418.jpeg', true, true, 4.4),
('North Indian Thali', 'Wholesome meal with roti, dal, paneer, and rice.', 'Wheat flour, Paneer, Lentils, Rice, Spices', 249.00, 9, 'https://images.pexels.com/photos/8148149/pexels-photo-8148149.jpeg', true, true, 4.5),
('Samosa', 'Crispy pastry filled with spiced potatoes and peas.', 'Flour, Potatoes, Peas, Spices, Oil', 39.00, 10, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=800&q=80', true, true, 4.3),
('French Fries', 'Golden and crispy deep fried potato strips.', 'Potatoes, Oil, Salt, Peri peri', 99.00, 10, 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?auto=format&fit=crop&w=800&q=80', true, true, 4.1),
('Paneer Tikka', 'Marinated paneer cubes grilled in a tandoor.', 'Paneer, Yogurt, Tikka spices, Capsicum, Onion', 199.00, 10, 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?auto=format&fit=crop&w=800&q=80', true, true, 4.5);

-- Coupons
INSERT INTO coupons (code, description, discount_percent, max_discount, min_order_amount) VALUES
('WELCOME50', '50% OFF on your order up to ₹150', 50, 150.00, 100.00),
('FOODHUB20', '20% OFF on all orders above ₹200', 20, 200.00, 200.00),
('FREEDEL', 'Free Delivery special offer', 10, 50.00, 150.00);

-- Reviews
INSERT INTO reviews (user_id, food_id, user_name, rating, comment) VALUES
(1, 1, 'John Doe', 5, 'Super fresh Margherita pizza! Cheese quality was top notch.'),
(1, 7, 'John Doe', 5, 'Authentic biryani flavor and very generous chicken portion.'),
(1, 14, 'John Doe', 4, 'Creamy paneer butter masala, paired perfectly with butter naan.');

-- 11. wishlist
CREATE TABLE wishlist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    food_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE CASCADE,
    UNIQUE KEY uk_user_food (user_id, food_id),
    INDEX idx_user (user_id)
) ENGINE=InnoDB;
