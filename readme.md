# TCG Cards Relational Database (PostgreSQL)

A normalized relational database (3NF) built in **PostgreSQL** to store, catalog, and query Trading Card Game (TCG) card attributes, collection metadata, elemental types, and evolution stages. Developed as part of the **DIO AI Agents & SQL Bootcamp**, combining deterministic relational modeling with AI-assisted SQL generation and validation workflows.

---

## Database Architecture & Schema (3NF)

The schema eliminates data redundancy by separating lookup attributes into dedicated dimension tables linked via foreign keys to the main fact table (`tbl_cards`):

* **`tbl_collections`**: Stores set metadata (`collectionSetName`, `releaseDate`, `totalCardsInCollection`), covering sets such as *Base Set* (102 cards), *Jungle* (64 cards), and *Scarlet & Violet* (198 cards).
* **`tbl_types`**: Lookup table for elemental card types (`Grass`, `Fire`, `Water`, `Lightning`, `Psychic`, `Fighting`, `Darkness`, `Metal`, `Dragon`, `Colorless`, `Fairy`).
* **`tbl_stages`**: Lookup table for evolution and mechanic stages (`Basic`, `Stage 1`, `Stage 2`, `V`, `VMAX`, `VSTAR`, `ex`).
* **`tbl_cards`**: Core entity storing card statistics and combat attributes (`hp`, `name`, `type_id`, `stage_id`, `info`, `attack`, `damage`, `weakness`, `resistance`, `retreat`, `cardNumberInCollection`, `collection_id`).
* **Database View (`001_view_cards.sql`)**: Denormalized read layer joining `tbl_cards` with `tbl_collections`, `tbl_types`, and `tbl_stages` to expose human-readable card profiles without manual joins.

---

## Repository Structure

```text
tcg-cards-database/
├── assets/                                   # Reference card sample image for attribute mapping
├── db_scripts/
│   ├── tables/
│   │   └── 001_create_card_table.sql         # DDL script defining tables, PKs, and FKs
│   ├── seeds/
│   │   ├── 001_initial_seeds_cards.sql       # Lookup tables + initial card records
│   │   ├── 002_more_cards.sql                # Incremental batch 2
│   │   ├── 003_remains_from_collection_1.sql # Base Set completion batch
│   │   ├── 004_remains_from_collection_2.sql # Jungle completion batch
│   │   ├── 005_remains_from_collection_3.sql # Scarlet & Violet completion batch
│   │   
note on incremental batching
│   └── views/
│       └── 001_view_cards.sql                # Consolidated relational view
├── prompts/                                  # LLM prompts used for DDL/DML generation & auditing
├── tcg-cards.txt                             # Raw card dataset reference
└── README.md                                 # Project documentation
```

---

## Execution Order

To reproduce the database locally in PostgreSQL (via `psql`, pgAdmin, or Docker), execute the scripts in strict dependency order:

1. **Create Schema & Constraints:**
   ```bash
   psql -U <user> -d <database> -f db_scripts/tables/001_create_card_table.sql
   ```
2. **Populate Lookup & Seed Data (Incremental Batches):**
   ```bash
   psql -U <user> -d <database> -f db_scripts/seeds/001_initial_seeds_cards.sql
   psql -U <user> -d <database> -f db_scripts/seeds/002_more_cards.sql
   psql -U <user> -d <database> -f db_scripts/seeds/003_remains_from_collection_1.sql
   psql -U <user> -d <database> -f db_scripts/seeds/004_remains_from_collection_2.sql
   psql -U <user> -d <database> -f db_scripts/seeds/005_remains_from_collection_3.sql
   ```
   > **Engineering Note:** Seed inserts are partitioned into sequential files to isolate syntax or foreign-key constraint errors during bulk ingestion.
3. **Create Consolidated View:**
   ```bash
   psql -U <user> -d <database> -f db_scripts/views/001_view_cards.sql
   ```

---

## AI-Assisted Workflow

The `prompts/` directory documents the structured prompts used to generate DDL constraints, map raw card attributes into normalized `INSERT` statements, and audit referential integrity across ~360+ card records.
