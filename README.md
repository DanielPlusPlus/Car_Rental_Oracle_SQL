# Car Rental / Wypożyczalnia samochodów

## EN

### Overview

This repository contains an Oracle SQL and PL/SQL project developed for a car rental business. It includes a relational database, sample data, a data warehouse, and analytical SQL queries for both models. The work was carried out during the second year of studies at Kielce University of Technology. The original description is available in [docs/project_description.pdf](docs/project_description.pdf) (in Polish). Its aim was to compare query execution times in the database and the data warehouse and demonstrate that the data warehouse provides faster execution of analytical queries. The documentation describes the database schema, the data transfer process to the warehouse, and the topics covered by the analytical queries included in this repository.

### Features

- Define a relational database schema for vehicles, customers, employees, locations, payments, and rentals.
- Load sample records into the database with Oracle SQL*Loader control files and CSV data.
- Create a dimensional data warehouse with rental facts and descriptive dimensions.
- Populate warehouse dimensions and facts from the database using PL/SQL procedures.
- Compare analytical query execution speed in the database and the data warehouse.
- Demonstrate `ROLLUP`, `CUBE`, analytic partitions, window functions, and ranking functions.

### Diagrams

**Database schema**

![Database diagram](screenshots/database_diagram.png)

**Data warehouse schema**

![Data warehouse diagram](screenshots/data_warehouse_diagram.png)

### Database Entities

| Table | Description |
|---|---|
| Engine_Type | Engine types. |
| Fuel_Type | Fuel or power supply types. |
| Engine | Engine specifications and links to engine and fuel types. |
| Category | Vehicle categories. |
| Brake_System | Brake system types. |
| Transmission_Type | Transmission types. |
| Transmission | Gearbox details and transmission type. |
| Color | Vehicle colors. |
| Body_Type | Body styles. |
| Body | Body dimensions, seats, doors, and body style. |
| Make | Vehicle makes. |
| Model | Vehicle models. |
| Car | Fleet vehicles and their technical, pricing, and classification references. |
| Payment | Available payment methods. |
| Employee | Employee details and employment information. |
| Province | Provinces. |
| City | Cities and their provinces. |
| Street | Streets and their cities. |
| Customer | Customer contact details and address reference. |
| Rental | Rental dates, duration, cost, and references to the customer, car, employees, payment, and location. |

### Data Warehouse Entities

The warehouse uses the Rental_HD fact table and the following descriptive and time dimensions:

| Table | Description |
|---|---|
| Province_HD | Province dimension. |
| Body_Type_HD | Vehicle body-style dimension. |
| Transmission_Type_HD | Transmission-type dimension. |
| Make_HD | Vehicle make dimension. |
| Year_HD | Year dimension used for rental and return dates. |
| Employee_HD | Employee dimension. |
| Engine_Type_HD | Engine-type dimension. |
| Month_HD | Month dimension used for rental and return dates. |
| Day_HD | Day dimension used for rental and return dates. |
| Customer_HD | Customer dimension. |
| Fuel_Type_HD | Fuel or power supply dimension. |
| Payment_HD | Payment method dimension. |
| Model_HD | Vehicle model dimension. |
| City_HD | City dimension. |
| Car_HD | Vehicle dimension with registration and pricing attributes. |
| Color_HD | Vehicle color dimension. |
| Category_HD | Vehicle category dimension. |
| Rental_HD | Rental facts, including cost, duration, and references to descriptive and date dimensions. |

### Analytical Queries

Each query topic has one script for the database and one for the data warehouse.

| Topic | Examples |
|---|---|
| `ROLLUP` | Rental totals by vehicle brand, category, city, and body type. |
| `CUBE` | Rental-hour averages and rental counts across multiple dimensions. |
| Analytic partitions | Per-vehicle cost totals, rental counts, and daily price ranges. |
| Window functions | Running averages, decade-based revenue, and rolling rental counts. |
| Ranking functions | Rankings of cities, employees, and payment methods. |

### Project Structure

```text
.
├── 01 - database/             
│   ├── data/                       # CSV data and SQL*Loader control files
│   ├── drop_schema.sql             # Removes database tables
│   ├── load_data.bat               # Loads sample data
│   └── schema.sql                  # Creates database tables
├── 02 - data warehouse/       
│   ├── drop_schema.sql             # Removes warehouse tables
│   ├── load_data.sql               # Populates the warehouse using PL/SQL
│   └── schema.sql                  # Creates warehouse tables
├── 03 - analytical queries/
│   ├── 01 - rollup/                # ROLLUP query scripts
│   ├── 02 - cube/                  # CUBE query scripts
│   ├── 03 - analytic partitioning/ # Analytic partition query scripts
│   ├── 04 - window functions/      # Window function query scripts
│   └── 05 - ranking functions/     # Ranking function query scripts
├── docs/                           # Project documentation
├── screenshots/                    # Entity-relationship diagrams
└── README.md                       # this file
```

### Setup and Execution

Run the scripts in this order:

1. Connect to Oracle and execute `01 - database/schema.sql`.
2. Set the Oracle username and password in `01 - database/load_data.bat`, then run the batch file. It changes into the `data` directory before loading the CSV files.
3. Execute `02 - data warehouse/schema.sql`.
4. Execute `02 - data warehouse/load_data.sql` while connected to the same Oracle account. The database tables must already contain the sample data.
5. Run any of the paired query scripts under `03 - analytical queries/`, choosing `database.sql` or `data_warehouse.sql` depending on which model you want to query.

The scripts are intended to be run with Oracle tools; they are not a standalone application or an automated migration framework. Review the SQL*Loader credentials and database connection before executing scripts in a non-local environment.

### Cleanup

- `01 - database/drop_schema.sql` drops the database tables.
- `02 - data warehouse/drop_schema.sql` drops the warehouse tables.

These scripts delete database objects and their data. Run them only when you intend to remove the corresponding schema objects.

### Technologies

- Oracle SQL and PL/SQL
- Oracle Database
- Oracle SQL*Loader
- CSV

---

## PL

### Opis

To repozytorium zawiera projekt wykonany w Oracle SQL i PL/SQL na potrzeby wypożyczalni samochodów. Obejmuje relacyjną bazę danych, przykładowe dane, hurtownię danych oraz zapytania analityczne dla obu modeli. Prace zrealizowano podczas II roku studiów na Politechnice Świętokrzyskiej. Oryginalny opis znajduje się w pliku [docs/project_description.pdf](docs/project_description.pdf) (w języku polskim). Jego celem było porównanie czasu wykonywania zapytań w bazie danych i hurtowni danych oraz wykazanie, że hurtownia danych zapewnia szybsze wykonywanie zapytań analitycznych. Dokumentacja opisuje schemat bazy danych, proces przenoszenia danych do hurtowni oraz zagadnienia poruszane w zapytaniach analitycznych zamieszczonych w repozytorium.

### Funkcjonalności

- Definiowanie relacyjnego schematu bazy danych obejmującego samochody, klientów, pracowników, lokalizacje, płatności i wypożyczenia.
- Import przykładowych rekordów do bazy danych za pomocą Oracle SQL*Loader, plików kontrolnych i danych CSV.
- Utworzenie wymiarowej hurtowni danych z tabelą faktów dotyczącą wypożyczeń i wymiarami opisowymi.
- Zasilanie wymiarów i faktów hurtowni na podstawie bazy danych przy użyciu procedur PL/SQL.
- Porównanie szybkości wykonywania zapytań analitycznych w bazie danych i hurtowni oraz wykazanie przewagi szybkości hurtowni.
- Przykłady użycia `ROLLUP`, `CUBE`, partycji analitycznych, funkcji okienkowych i funkcji rankingowych.

### Diagramy

**Schemat bazy danych**

![Diagram bazy danych](screenshots/database_diagram.png)

**Schemat hurtowni danych**

![Diagram hurtowni danych](screenshots/data_warehouse_diagram.png)

### Encje występujące w bazie danych

| Tabela | Opis |
|---|---|
| Rodzaj_silnika | Rodzaje silników. |
| Rodzaj_zasilania | Rodzaje zasilania lub paliwa. |
| Silnik | Parametry silnika oraz powiązania z jego rodzajem i rodzajem zasilania. |
| Kategoria | Kategorie pojazdów. |
| Uklad_hamulcowy | Rodzaje układów hamulcowych. |
| Rodzaj_skrzyni_biegow | Rodzaje skrzyń biegów. |
| Skrzynia_biegow | Dane skrzyni biegów i jej rodzaj. |
| Kolor | Kolory pojazdów. |
| Typ_nadwozia | Typy nadwozi. |
| Nadwozie | Wymiary nadwozia, liczba siedzeń i drzwi oraz typ nadwozia. |
| Marka | Marki pojazdów. |
| Model | Modele pojazdów. |
| Samochod | Samochody floty i ich dane techniczne, cenowe oraz klasyfikacyjne. |
| Platnosc | Dostępne metody płatności. |
| Pracownik | Dane pracowników i informacje o zatrudnieniu. |
| Wojewodztwo | Województwa. |
| Miasto | Miasta i przypisane do nich województwa. |
| Ulica | Ulice i przypisane do nich miasta. |
| Klient | Dane kontaktowe klienta i powiązanie z adresem. |
| Wypozyczenie | Daty, czas trwania i koszt wypożyczenia oraz powiązania z klientem, samochodem, pracownikami, płatnością i lokalizacją. |

### Encje występujące w bazie danych

Tabela faktów Wypozyczenie_HD jest połączona z wymiarami opisowymi i wymiarami czasu:

| Tabela | Opis |
|---|---|
| Wojewodztwo_HD | Wymiar województwa. |
| Typ_nadwozia_HD | Wymiar typu nadwozia pojazdu. |
| Rodzaj_skrzyni_biegow_HD | Wymiar rodzaju skrzyni biegów. |
| Marka_HD | Wymiar marki pojazdu. |
| Rok_HD | Wymiar roku używany dla dat wypożyczenia i zwrotu. |
| Pracownik_HD | Wymiar pracownika. |
| Rodzaj_silnika_HD | Wymiar rodzaju silnika. |
| Miesiac_HD | Wymiar miesiąca używany dla dat wypożyczenia i zwrotu. |
| Dzien_HD | Wymiar dnia używany dla dat wypożyczenia i zwrotu. |
| Klient_HD | Wymiar klienta. |
| Rodzaj_zasilania_HD | Wymiar rodzaju zasilania lub paliwa. |
| Platnosc_HD | Wymiar metody płatności. |
| Model_HD | Wymiar modelu pojazdu. |
| Miasto_HD | Wymiar miasta. |
| Samochod_HD | Wymiar samochodu z numerem rejestracyjnym i danymi cenowymi. |
| Kolor_HD | Wymiar koloru pojazdu. |
| Kategoria_HD | Wymiar kategorii pojazdu. |
| Wypozyczenie_HD | Fakty dotyczące wypożyczeń: koszt, czas trwania oraz powiązania z wymiarami opisowymi i wymiarami dat. |

### Zapytania analityczne

Każdy temat ma osobny skrypt dla bazy danych i hurtowni danych.

| Temat | Przykłady |
|---|---|
| `ROLLUP` | Podsumowania wypożyczeń według marki, kategorii, miasta i typu nadwozia. |
| `CUBE` | Średnia liczba godzin wypożyczenia i liczba wypożyczeń w wielu wymiarach. |
| Partycje analityczne | Sumy kosztów dla samochodu, liczby wypożyczeń i dzienne zakresy cen. |
| Funkcje okienkowe | Średnie kroczące, przychody w dekadach i kroczące liczby wypożyczeń. |
| Funkcje rankingowe | Rankingi miast, pracowników i metod płatności. |

### Struktura projektu

```text
.
├── 01 - database/
│   ├── data/                  # Pliki CSV i pliki kontrolne SQL*Loader
│   ├── drop_schema.sql        # Usuwa tabele bazy danych
│   ├── load_data.bat          # Importuje przykładowe dane
│   └── schema.sql             # Tworzy tabele bazy danych
├── 02 - data warehouse/
│   ├── drop_schema.sql        # Usuwa tabele hurtowni
│   ├── load_data.sql          # Zasila hurtownię za pomocą PL/SQL
│   └── schema.sql             # Tworzy tabele hurtowni
├── 03 - analytical queries/
│   ├── 01 - rollup/           # Skrypty zapytań ROLLUP
│   ├── 02 - cube/             # Skrypty zapytań CUBE
│   ├── 03 - analytic partitioning/ # Skrypty partycji analitycznych
│   ├── 04 - window functions/ # Skrypty funkcji okienkowych
│   └── 05 - ranking functions/ # Skrypty funkcji rankingowych
├── docs/                      # Dokumentacja projektu
├── screenshots/               # Diagramy encji i relacji
└── README.md# ten plik
```

### Konfiguracja i kolejność uruchamiania

Uruchamiaj skrypty w następującej kolejności:

1. Połącz się z Oracle i wykonaj `01 - database/schema.sql`.
2. Ustaw nazwę użytkownika i hasło Oracle w `01 - database/load_data.bat`, a następnie uruchom plik BAT. Skrypt przechodzi do katalogu `data` przed importem plików CSV.
3. Wykonaj `02 - data warehouse/schema.sql`.
4. Wykonaj `02 - data warehouse/load_data.sql` na tym samym koncie Oracle. Tabele bazy danych muszą wcześniej zawierać przykładowe dane.
5. Uruchom wybrane skrypty z `03 - analytical queries/`, wybierając `database.sql` albo `data_warehouse.sql`, zależnie od analizowanego modelu.

Skrypty są przeznaczone do uruchamiania za pomocą narzędzi Oracle; projekt nie jest samodzielną aplikacją ani automatycznym frameworkiem migracyjnym. Przed uruchomieniem w środowisku innym niż lokalne sprawdź dane logowania SQL*Loader i połączenie z bazą.

### Czyszczenie bazy

- `01 - database/drop_schema.sql` usuwa tabele bazy danych.
- `02 - data warehouse/drop_schema.sql` usuwa tabele hurtowni.

Skrypty te usuwają obiekty bazy danych wraz z ich danymi. Uruchamiaj je tylko wtedy, gdy chcesz usunąć odpowiednie obiekty schematu.

### Technologie

- Oracle SQL i PL/SQL
- Oracle Database
- Oracle SQL*Loader
- CSV
