# Metering Application (CAP Node.js ohne HANA)

This is a **SAP Cloud Application Programming (CAP)** Node.js project that provides a metering data management application with a Fiori UI. It uses **SQLite** as the database (without SAP HANA), making it easy to run locally and deploy without a HANA instance.

## What does this project do?

- Manages metering records (e.g. energy consumption readings in kWh)
- Validates that metering values are monotonically increasing over time — a newer date must have a higher metering value than any earlier date
- Exposes an OData service (`MeteringService`) with draft support for the Fiori UI
- Provides a Fiori Elements UI for creating, reading, updating and deleting metering records

## Project Layout

File or Folder | Purpose
---------|----------
`app/` | Fiori Elements UI frontend
`db/` | Domain model (`schema.cds`) and sample data
`srv/` | OData service definition (`service.cds`) and business logic (`service.js`)
`server.js` | Custom server entry point (handles schema deployment in production)
`schema.sql` | SQL schema used as fallback for production deployment
`readme.md` | This guide

## Technology Stack

- **Runtime**: Node.js ≥ 20
- **Framework**: [@sap/cds](https://cap.cloud.sap) (SAP Cloud Application Programming Model)
- **Database**: SQLite via [@cap-js/sqlite](https://www.npmjs.com/package/@cap-js/sqlite) (no HANA required)
- **UI**: SAP Fiori Elements via [cds-plugin-ui5](https://www.npmjs.com/package/cds-plugin-ui5)

## Getting Started

Install dependencies:

```bash
npm install
```

Start the application in development mode (with live reload):

```bash
npm run watch
# or: cds watch
```

Open the Fiori UI in your browser at <http://localhost:4004>.

## Build & Deploy

Build for production:

```bash
npm run build
```

## Learn More

Learn more about SAP CAP at <https://cap.cloud.sap>.
