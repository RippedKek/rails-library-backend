# 📚 Library Management Backend (Rails + PostgreSQL)

This is a simple **Library Management System backend** built with **Ruby on Rails** and **PostgreSQL**.  
It manages **Books**, **Members**, and **Loans** with proper validations, database constraints, and associations.

---

## 🚀 Features

- Manage books, members, and loans
- Validations at both application and database level
- PostgreSQL foreign keys and constraints for data integrity
- Ready to extend with API endpoints

---

## 🛠️ Tech Stack

- **Ruby on Rails** (7.x)
- **PostgreSQL**
- Active Record Migrations
- RSpec / Minitest (for testing)

---

## 📂 Models

### **Book**

Represents a library book.

| Field            | Type     | Notes               |
| ---------------- | -------- | ------------------- |
| `title`          | string   | required, indexed   |
| `author`         | string   | required            |
| `published_date` | date     | required            |
| `available`      | boolean  | default: true       |
| `copies_count`   | integer  | default: 0          |
| `isbn`           | string   | unique when present |
| `created_at`     | datetime |                     |
| `updated_at`     | datetime |                     |

**Associations**

- `has_many :loans, dependent: :destroy`
- `has_many :members, through: :loans`

---

### **Member**

Represents a library member.

| Field        | Type     | Notes                              |
| ------------ | -------- | ---------------------------------- |
| `name`       | string   | required                           |
| `email`      | string   | required, unique, format-validated |
| `created_at` | datetime |                                    |
| `updated_at` | datetime |                                    |

**Associations**

- `has_many :loans, dependent: :destroy`
- `has_many :books, through: :loans`

---

### **Loan**

Represents a loan of a book by a member.

| Field         | Type     | Notes                                          |
| ------------- | -------- | ---------------------------------------------- |
| `book_id`     | integer  | required, FK → books                           |
| `member_id`   | integer  | required, FK → members                         |
| `due_date`    | date     | required, check constraint ≥ today             |
| `returned_at` | datetime | optional                                       |
| `status`      | integer  | enum: { borrowed: 0, returned: 1, overdue: 2 } |
| `created_at`  | datetime |                                                |
| `updated_at`  | datetime |                                                |

**Associations**

- `belongs_to :book`
- `belongs_to :member`

---

## ⚙️ Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/your-username/library-backend.git
   cd library-backend
   ```
2. Install dependencies:
   ```bash
   bundle install
   ```
3. Create and migrate the database:
   ```bash
   rails db:create db:migrate db:seed
   ```
4. Start the server:
   ```bash
   rails server
   ```

---

## 📖 API Documentation (Coming Soon)

API endpoints will be added here once controllers and routes are implemented.
Planned endpoints include:

- GET /books → list all books

- POST /books → add a book

- GET /members → list all members

- POST /loans → create a new loan

- PATCH /loans/:id/return → return a borrowed book
