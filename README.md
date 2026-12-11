# Sugar&Spice Catering

Java web application for a catering business. Customers can browse the menu and catering packages and place orders, a manager can review all orders, and an administrator can manage users. Built with Servlets, JSP and MySQL, using role-based access.

## Features

**Visitors**
- Browse the home page, the menu (products) and catering packages
- Register a new account and log in

**Customers (role `korisnik`)**
- Order products from the menu
- Order catering packages (name, description, price and number of people)

**Manager (role `menadzer`)**
- View all orders: customer, date, type (product or package), item and price

**Administrator (role `admin`)**
- Admin panel for managing users: view, add and delete users and assign roles

After login the user is redirected automatically based on their role.

## Technologies

- Java 8, Servlets, JSP
- MySQL / MariaDB (JDBC, MySQL Connector/J 8.0.28)
- Apache Tomcat
- HTML, CSS
- NetBeans IDE (Ant web project), XAMPP

## Database

The database is called `sands` and the script is in [`sands.sql`](sands.sql). It contains the table structure and sample data.

| Table | Description |
|-------|-------------|
| `uloga` | roles: `korisnik`, `menadzer`, `admin` |
| `korisnik` | users with username, password, name, email and role |
| `proizvod` | menu items with description and price |
| `paket` | catering packages with description, price and number of people |
| `narudzbine` | orders, linked to a user and to either a product or a package |

Sample data: 3 roles, 8 users, 12 products, 8 packages and 12 orders.

## How to run

1. Install **XAMPP** (Apache is not required, only MySQL), **NetBeans** and **Apache Tomcat** (the project was built with Tomcat 8, Java 8).
2. Start **MySQL** in the XAMPP Control Panel and open `http://localhost/phpmyadmin` (this needs Apache running too).
3. Create a new database named `sands` (collation `utf8mb4_general_ci`), select it and use **Import** to load `sands.sql`.
4. Open the project in NetBeans: **File → Open Project** and select the project folder.
5. Add Tomcat in NetBeans if needed (**Tools → Servers**), then right-click the project and choose **Run**.
6. Open `http://localhost:8080/SugarAndSpice/` (the port may differ depending on your Tomcat settings).

The database connection (`localhost:3306`, database `sands`, user `root`, empty password) is defined in `src/java/database/DBKonekcija.java` and also directly in `MenuServlet.java` and `PaketServlet.java`. If your MySQL uses a different port or password, change it in these files.

## Test accounts

Sample accounts from `sands.sql`:

| Role | Username | Password |
|------|----------|----------|
| Admin | `admin` | `admin123` |
| Manager | `menadzer1` | `1234` |
| Customer | `sasa01` | `123` |

## Project structure

```
├── src/java/
│   ├── database/   # DBKonekcija (connection), DBUtil (queries)
│   ├── model/      # Korisnik, Uloga, Proizvod, Paket, Narudzbina
│   └── servlet/    # Login, Logout, Registracija, Admin, Menadzer, Menu, Paket servlets
├── web/
│   ├── *.jsp       # pages: index, login, registracija, meni, paket, admin, menadzer, header, footer
│   ├── css/        # styles
│   ├── images/     # images
│   └── WEB-INF/lib # MySQL JDBC driver
├── nbproject/      # NetBeans project configuration
├── build.xml
└── sands.sql       # database script
```

## Limitations and possible improvements

- Passwords are stored in plain text; they should be hashed (for example with BCrypt).
- Database credentials are hardcoded and could be moved to a configuration file or a connection pool.
- Orders have no quantity or status, and there is no payment or order confirmation.

## Author

Saša Stojković
