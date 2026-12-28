# Cinema Ticket Booking System

**Route Upskill Academy - SQL Part Project: Database Design**
Database: `cinema_db` (MySQL)

## About
A small database for a cinema. It stores movies, screens, shows, customers, their ticket bookings and the payments for those bookings.

## Files
| File | Description |
|---|---|
| `cinema_booking.sql` | Creates the database, tables, sample data and check queries |
| `cinema_er_diagram.png` | ER diagram generated using MySQL Workbench |
| `README.md` | This file |

## How to run
1. Open MySQL Workbench and connect to your server.
2. Open `cinema_booking.sql`.
3. Run the whole script (lightning icon).
4. The last queries at the end of the script show the tables and the data.

## Tables

| Table | What it stores | Foreign keys |
|---|---|---|
| `genres` | Genre names (Action, Comedy...) | - |
| `languages` | Language names | - |
| `movies` | Title, duration, certificate, release date | `genre_id`, `language_id` |
| `screens` | Screen name, total seats, screen type | - |
| `shows` | Movie + screen + date + time + ticket price | `movie_id`, `screen_id` |
| `customers` | Name, phone, email | - |
| `bookings` | Seats booked by a customer for a show | `customer_id`, `show_id` |
| `payments` | Payment method, amount, status | `booking_id` |

## Relationships
- One genre has many movies.
- One language has many movies.
- One movie has many shows.
- One screen has many shows.
- One show has many bookings.
- One customer has many bookings.
- One booking has one payment.

## Why separate tables?
Each fact is stored only once. Genre and language are kept in their own tables so the same text is not typed again for every movie. Show details are kept in `shows` so a booking only needs a `show_id`.

## Data types
| Type | Used for | Reason |
|---|---|---|
| `INT AUTO_INCREMENT` | IDs | Unique number, generated automatically |
| `VARCHAR` | Names, titles, email | Length varies |
| `CHAR(10)` | Phone number | Always 10 digits |
| `DECIMAL(p,2)` | Prices and amounts | Exact money values, no rounding error |
| `DATE`, `TIME`, `DATETIME` | Show date and time, booking time | Proper date and time handling |
| `ENUM` | Certificate, screen type, status, payment method | Only a fixed set of values allowed |
| `SMALLINT`, `TINYINT` | Duration, seats | Small numbers, saves space |

## Constraints
- **PRIMARY KEY** on every table.
- **FOREIGN KEY** links the related tables.
- **NOT NULL** on required columns.
- **UNIQUE** on phone, email, screen name, genre name, language name, one payment per booking, and one show per screen at a given date and time.
- **CHECK** duration > 0, seats between 1 and 10, price > 0, amount > 0.
- **DEFAULT** for booking status, payment status, and booking and payment time.

## Sample data
Every table has at least 5 rows. One booking is `Cancelled` and its payment is `Refunded`.
