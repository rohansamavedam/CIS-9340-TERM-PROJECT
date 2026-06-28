# Bearcat Holdings Property Management Database

A normalized MySQL database and Retool prototype for managing rental properties, customers, tenants, vendors, inspections, contracts, listings, and payment transactions. This project was built as a graduate database management term project to demonstrate ER modeling, relational schema design, normalization, foreign-key constraints, mock data loading, and dashboard-driven CRUD workflows.

## Project Overview

Bearcat Holdings is a property management system designed for a company that manages rental properties across multiple customers, offices, tenants, and vendors. The database supports selected property listings, short-term rental agreements, management contracts, vendor inspections, payment transactions, and role-specific operational views.

## Tech Stack

- **Database:** MySQL
- **Data Modeling:** MySQL Workbench, ER modeling, physical schema design
- **Mock Data:** Tonic Fabricate generated SQL load script
- **Dashboard Prototype:** Retool
- **Core Concepts:** Normalization, subtype/generalization modeling, primary keys, foreign keys, transactional data modeling, referential integrity

## Database Design

### Conceptual Model

The conceptual model maps the main business entities and relationships across customers, tenants, vendors, property listings, contracts, rental agreements, inspections, payment transactions, employees, and PMC offices.

![Conceptual ER Model](assets/conceptual-model.png)

### Physical Model

The physical model translates the business requirements into a MySQL relational schema with normalized tables, primary keys, and foreign-key relationships.

![Physical MySQL Schema](assets/physical-model.png)

## Key Design Decisions

- Used a generalized `party` structure to support people, organizations, customers, tenants, vendors, and employees without duplicating shared identity data.
- Normalized reusable entities such as `address` and `legal_document` to reduce redundancy and improve maintainability.
- Separated `contract`, `rental_agreement`, `inspection`, `listing`, and `payment_transaction` into dedicated tables so each workflow can be queried and extended independently.
- Modeled transaction metadata through lookup tables such as `PaymentPurpose` and `paymentmethod`.
- Used foreign-key constraints to enforce relationships between properties, customers, offices, vendors, tenants, contracts, and payments.

## Main Entities

- `party`, `person`, `organization`
- `customer`, `tenant`, `vendor`, `pmc_employee`, `pmc_office`
- `property`, `listing`, `address`
- `legal_document`, `contract`, `rental_agreement`
- `inspection`, `payment_transaction`, `PaymentPurpose`, `paymentmethod`
- `vendor_has_address`

## Dashboard Prototype

The Retool prototype demonstrates how the database can support role-based workflows for:

- Employees managing properties, rentals, contracts, inspections, and vendors
- Tenants browsing available rental properties and creating rental agreements
- Customers adding/listing properties and viewing rental/payment activity
- Vendors viewing assigned inspections and property-related work

## Repository Structure

```text
.
├── assets/
│   ├── conceptual-model.png
│   ├── physical-model.png
│   └── employee-dashboard-preview.png
├── docs/
│   ├── term-project-report.pdf
│   └── term-project-slides.pptx
├── models/
│   └── physical-model.mwb
├── sql/
│   ├── 01_create_schema.sql
│   └── 02_tonic_fabricate_mock_data_load.sql
├── .gitignore
└── README.md
```

## Local Setup

### 1. Create the database schema

```bash
mysql -u root -p < sql/01_create_schema.sql
```

You can also open `models/physical-model.mwb` in MySQL Workbench and forward-engineer the schema manually.

### 2. Load mock data

```bash
mysql -u root -p term_project < sql/02_tonic_fabricate_mock_data_load.sql
```

### 3. Connect a dashboard tool

Connect Retool, MySQL Workbench, or another SQL client to the `term_project` database and query the normalized tables.

Example:

```sql
SELECT
  p.propertyId,
  p.title,
  p.status,
  p.weeklyRentingCost,
  a.city,
  a.state,
  a.country
FROM property p
JOIN address a ON p.addressId = a.addressId
ORDER BY p.propertyId;
```

## What This Project Demonstrates

This project demonstrates the full database design lifecycle: translating business requirements into an ER model, converting the model into a normalized relational schema, enforcing data integrity through keys and constraints, generating mock data, and validating the design through a working Retool dashboard prototype.

## Future Improvements

- Add authentication and role-based access control for employees, customers, tenants, and vendors.
- Add analytics dashboards for active rentals, revenue trends, inspection status, and property availability.
- Improve validation and error handling for dashboard write operations.
- Expand the schema with notification workflows for rent due dates, inspection reminders, and contract renewals.
