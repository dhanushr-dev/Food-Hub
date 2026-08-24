# 🧡 FoodHub — Online Food Ordering Platform

[![Live Demo](https://img.shields.io/badge/🔴_Live_Demo-FoodHub-FF6B35?style=for-the-badge)](https://food-hub-foys.onrender.com/)
[![Java](https://img.shields.io/badge/Java-17-ED8B00?style=flat&logo=openjdk&logoColor=white)](https://openjdk.org/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=flat&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Render](https://img.shields.io/badge/Deployed_on-Render-46E3B7?style=flat&logo=render&logoColor=white)](https://render.com/)

A complete, interview-ready Java Web Application for online food ordering. Built from scratch using **Jakarta Servlet/JSP**, **JDBC**, **MySQL**, and deployed on **Render** with embedded **Apache Tomcat 10.1**.

> 🌐 **Live Demo**: [https://food-hub-foys.onrender.com/](https://food-hub-foys.onrender.com/)
>
> ⚠️ *Free tier — first request may take ~30-60 seconds if the service has been inactive.*

---

## Overview

FoodHub is a full-stack food delivery platform where:
- **Customers** can browse food, search/filter, manage a cart, place orders, and track order history.
- **Administrators** can manage food items, categories, customers, and orders through a dedicated admin panel.

This project demonstrates fundamental Java Web development concepts without relying on Spring, Hibernate, or CSS frameworks.

---

## Features

### Customer Features
- 🔐 Registration & Login with BCrypt password hashing
- 🏠 Home page with hero section, popular dishes, and category browsing
- 📋 Full menu with search, category filter, veg-only filter, and price/rating sorting
- 🍕 Detailed food pages with image, description, ingredients, and ratings
- 🛒 Shopping cart with add, update quantity, remove, and clear operations
- 💳 Interactive checkout with delivery details, Cash on Delivery, and Mock UPI/Card Payment Gateway
- ❤️ Wishlist / Favorites system to heart items and view them in a dedicated favorites list
- 📦 Order history and detailed order tracking
- 👤 Profile management (name, phone, address)

### Admin Features
- 📊 Dashboard with stats (users, foods, categories, orders, revenue)
- 🍽️ Food CRUD (Add, View, Search, Edit, Delete, Toggle availability)
- 📂 Category CRUD with safe deletion (prevents if food exists)
- 📦 Order management (View, Filter by status, Update status)
- 👥 User management (View, Search, Enable/Disable accounts)

### Security Features
- 🔒 BCrypt password hashing (jBCrypt 0.4)
- 🛡️ CSRF token protection on all state-changing forms
- 🔄 Session fixation protection (session rotation on login)
- 🚫 Authentication filters (`/customer/*` and `/admin/*`)
- ✅ Resource ownership verification (users can only access their own data)
- 💉 SQL injection prevention (PreparedStatement everywhere)
- 🧹 XSS prevention (`<c:out>` for user-generated content)
- 🔗 Image URL validation (rejects `javascript:`, `data:`, `file:` schemes)
- 🚧 Custom error pages (404, 500, Unauthorized) — no stack traces exposed

---

## Technology Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| Language | Java | 17 |
| Server | Apache Tomcat (Embedded) | 10.1.28 |
| Servlet API | Jakarta Servlet | 6.0.0 |
| JSP API | Jakarta JSP | 3.1.0 |
| JSTL | Jakarta JSTL | 3.0.0 |
| Database | MySQL | 8.0+ |
| JDBC Driver | MySQL Connector/J | 9.1.0 |
| Password Hashing | jBCrypt | 0.4 |
| Build | Maven | 3.8+ |
| Packaging | Fat JAR (maven-shade-plugin) | - |
| Containerization | Docker (multi-stage) | - |
| Deployment | Render (Free Tier) | - |
| Database Hosting | Aiven MySQL (Free Tier) | - |
| Frontend | HTML5, CSS3, Vanilla JS | - |

---

## Architecture

Clean MVC with DAO pattern and Service layer:

```
Browser
   ↓
JSP + HTML + CSS + JavaScript    ← Presentation Layer
   ↓
Servlet (Controller)              ← Request/Response handling
   ↓
Service                           ← Business logic & validation
   ↓
DAO                               ← Database operations
   ↓
JDBC + PreparedStatement          ← Data access
   ↓
MySQL (InnoDB)                    ← Persistent storage
```

### Layer Responsibilities
- **JSP** — Presentation only (JSTL + EL, zero scriptlets)
- **Servlet** — Request handling, forwarding to JSP
- **Service** — Business rules, validation, transaction management
- **DAO** — Database CRUD operations
- **Model** — POJOs representing data entities
- **Filter** — Authentication and authorization
- **Utility** — DB connection, CSRF tokens, session management

---

## Project Structure

```
Food-Hub/
├── pom.xml                          # Maven build configuration
├── Dockerfile                       # Multi-stage Docker build for Render
├── render.yaml                      # Render deployment blueprint
├── README.md                        # This file
├── .gitignore                       # Git ignore rules
├── database/
│   └── foodhub.sql                  # Complete database schema + sample data
├── src/main/
│   ├── java/com/foodhub/
│   │   ├── Main.java                # Embedded Tomcat launcher
│   │   ├── controller/
│   │   │   ├── admin/               # Admin servlets (5 files)
│   │   │   ├── auth/                # Auth servlets (5 files)
│   │   │   └── customer/            # Customer servlets (13 files)
│   │   ├── dao/                     # Data Access Objects (7 files)
│   │   ├── model/                   # POJOs (9 files)
│   │   ├── service/                 # Business logic (6 files)
│   │   ├── filter/                  # Auth & CSRF filters (3 files)
│   │   └── util/                    # Utilities (4 files)
│   ├── resources/
│   │   ├── db.properties.example    # Database config template
│   │   └── db.properties            # Local config (git-ignored)
│   └── webapp/
│       ├── css/style.css            # Customer styles (~1700 lines)
│       ├── css/admin.css            # Admin panel styles
│       ├── js/app.js                # Vanilla JavaScript
│       ├── index.jsp                # Redirect to /home
│       └── WEB-INF/
│           ├── web.xml              # Deployment descriptor
│           └── views/
│               ├── auth/            # Login, Register (2 files)
│               ├── customer/        # Customer views (9 files)
│               ├── admin/           # Admin views (9 files)
│               └── error/           # Error pages (3 files)
```

**Total: 52 Java files, 23 JSP files, 2 CSS files, 1 JS file, 1 SQL file**

---

## Database Schema

9 InnoDB tables with proper foreign keys, indexes, and constraints:

```
┌──────────┐     ┌────────────┐     ┌───────────┐
│  users   │────>│    cart     │────>│ cart_items │
└──────────┘     └────────────┘     └───────────┘
     │                                     │
     │           ┌────────────┐     ┌──────┴──────┐
     │──────────>│  addresses │     │ food_items  │
     │           └────────────┘     └──────┬──────┘
     │                │                     │
     │           ┌────┴────┐         ┌──────┴──────┐
     └──────────>│ orders  │────────>│ order_items │
                 └─────────┘         └─────────────┘

┌──────────┐     ┌────────────┐
│  admins  │     │ categories │──────> food_items
└──────────┘     └────────────┘
```

### Key Design Decisions
- **Order item snapshots**: `food_name` and `food_price` are copied to `order_items` at order time
- **One cart per user**: `cart.user_id` is UNIQUE
- **Unique cart items**: `UNIQUE(cart_id, food_id)` prevents duplicates
- **Soft delete for users**: `is_active` flag instead of hard delete
- **Category protection**: `ON DELETE RESTRICT` prevents deleting categories with food items

---

## Setup Requirements

- **Java 17** (JDK)
- **Apache Maven** 3.8+
- **MySQL** 8.0+
- **Apache Tomcat** 10.1.x

---

## MySQL Setup

1. Start MySQL server
2. Open MySQL client or GUI tool
3. Run the SQL script:

```sql
source d:/Food-Hub/database/foodhub.sql;
```

This creates the `foodhub_db` database with all 9 tables, indexes, and sample data including:
- 1 admin account
- 1 test customer account
- 10 food categories
- 30 food items with real Unsplash images

---

## Database Configuration

1. Copy the example file:
```bash
cp src/main/resources/db.properties.example src/main/resources/db.properties
```

2. Edit `src/main/resources/db.properties` with your MySQL credentials:
```properties
db.url=jdbc:mysql://localhost:3306/foodhub_db
db.username=root
db.password=YOUR_MYSQL_PASSWORD
db.driver=com.mysql.cj.jdbc.Driver
```

> ⚠️ **Important**: Never commit `db.properties` to Git. It contains your real database password.

---

## Maven Build

Compile the project:
```bash
mvn clean compile
```

Package the fat JAR:
```bash
mvn clean package -DskipTests
```

The JAR file will be generated at:
```
target/foodhub.jar
```

Run locally (with embedded Tomcat):
```bash
java -jar target/foodhub.jar
```

---

## Local Development

1. Copy `src/main/resources/db.properties.example` → `src/main/resources/db.properties`
2. Edit with your local MySQL credentials
3. Run `mvn clean package -DskipTests`
4. Run `java -jar target/foodhub.jar`
5. Open http://localhost:8080/

---

## ☁️ Render Deployment (Cloud)

The app is deployed on **Render** (free tier) with **Aiven MySQL** (free tier).

### Prerequisites
- GitHub repository with the project code
- [Render](https://render.com) account (free)
- [Aiven](https://aiven.io) account (free) for MySQL hosting

### Step 1: Set Up Aiven MySQL

1. Create a **free MySQL service** on [console.aiven.io](https://console.aiven.io)
2. Note the **Host**, **Port**, **User**, and **Password** from the service overview
3. The default database `defaultdb` is used — tables are auto-created on first startup

### Step 2: Deploy on Render

1. Go to [dashboard.render.com](https://dashboard.render.com)
2. Click **New +** → **Web Service** → Connect your GitHub repo
3. Render auto-detects the `Dockerfile` → select **Docker** runtime
4. Set plan to **Free**
5. Add **Environment Variables**:

   | Variable | Value |
   |----------|-------|
   | `MYSQLHOST` | Your Aiven MySQL host |
   | `MYSQLPORT` | Your Aiven MySQL port |
   | `MYSQLUSER` | Your Aiven MySQL username |
   | `MYSQLPASSWORD` | Your Aiven MySQL password |
   | `MYSQLDATABASE` | `defaultdb` |

6. Click **Deploy Web Service**

> 💡 The app auto-initializes the database schema on first startup using the bundled `foodhub.sql` script.

---

## Test Credentials

> ⚠️ These are **development-only** credentials. Change them in production.

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@foodhub.com | Admin@123 |
| Customer | customer@foodhub.com | Customer@123 |

---

## Application Screens

### Customer Flow
1. **Home** — Hero section, popular dishes, browse categories
2. **Menu** — Search, category filter, veg-only, price/rating sort
3. **Food Details** — Full description, ingredients, rating, add to cart
4. **Cart** — Item list, quantity controls, order summary with tax/delivery
5. **Checkout** — Delivery address, order review, place order (COD)
6. **Orders** — Order history with status tracking
7. **Profile** — View and update personal information

### Admin Flow
1. **Dashboard** — Stats overview (users, foods, orders, revenue)
2. **Food Management** — Add, edit, delete, toggle availability, search
3. **Category Management** — Add, edit, safe delete
4. **Order Management** — View all, filter by status, update status
5. **User Management** — View all, search, enable/disable accounts

---

## Security Features

| Feature | Implementation |
|---------|---------------|
| Password Storage | BCrypt hashing (jBCrypt 0.4) |
| CSRF Protection | Session-stored UUID tokens validated on all POST requests |
| Session Fixation | Session rotation on authentication |
| Authentication | Servlet Filters on `/customer/*` and `/admin/*` |
| Authorization | Resource ownership checks (users access only their own data) |
| SQL Injection | PreparedStatement for all database queries |
| XSS Prevention | `<c:out>` for rendering user-generated content |
| Image URL Safety | Rejects `javascript:`, `data:`, `file:` URL schemes |
| Error Handling | Custom error pages, no stack traces exposed to users |
| Order Integrity | JDBC transactions with rollback on failure |
| Input Validation | Server-side validation for all forms |
| Status Validation | Strict order status transition enforcement |

---

## Future Enhancements

- [x] Online payment simulation (UPI/Card mock gateway)
- [ ] Real-time order tracking with WebSockets
- [ ] Email notifications (order confirmation, status updates)
- [ ] Restaurant multi-tenancy
- [ ] Food reviews and user ratings
- [ ] Address auto-complete with Google Maps
- [x] Wishlist/Favorites
- [ ] Coupon/Discount system
- [ ] Connection pooling (HikariCP)
- [ ] API endpoints for mobile apps

---

## Author

**Dhanush R**

- 📧 Email: [dhanushrmdy@gmail.com](mailto:dhanushrmdy@gmail.com)
- 💼 LinkedIn: [linkedin.com/in/dhanushr-dev](https://linkedin.com/in/dhanushr-dev)
- 🐙 GitHub: [github.com/dhanushr-dev](https://github.com/dhanushr-dev)

---

Built as a demonstration of fundamental Java Web development using:
HTML • CSS • JavaScript • Core Java • OOP • Collections • Exception Handling • JDBC • SQL • MySQL • Servlets • JSP • JSTL • EL • HTTP Sessions • Filters • Authentication • Authorization • MVC • DAO Pattern • Service Layer • CRUD • Transactions • Password Hashing • Server-side Validation
