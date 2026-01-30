# Tehnička dokumentacija — HotelManagement

Datum: 2026-01-29

Sadržaj:
- Sažetak i svrha
- Arhitektura sistema
- Komponente i opis klasa
- Baza podataka (shema i preporuke)
- Tokovi (sekvencijski opisi i UML sekvence)
- Dijagram klasa (PlantUML + datoteka)
- Deployment i zahtjevi
- Sigurnost i preporuke za poboljšanje
- Kako pokrenuti i testirati


1) Sažetak i svrha
- Desktop Java Swing aplikacija za upravljanje smještajem: login, upravljanje sobama, check-in, check-out, generiranje PDF računa.
- Namijenjena manjim hotelima/hostelima za lokalnu upotrebu.

2) Arhitektura sistema
- Monolitna desktop aplikacija napisana u Java SE (Swing), koristi MySQL za pohranu podataka.
- Glavni slojevi:
  - UI (Swing JFrame klase u `src/` kao što su `login`, `home`, `manageRoom`, `CustomerCheckIn`, `CustomerCheckOut`)
  - Business / kontrolni sloj (event handleri u UI klasama)
  - Persistence (pomoćne klase u `src/project`: `ConnectionProvider`, `Select`, `InsertUpdateDelete`, `tables`)
  - Integracije: iText za PDF, MySQL JDBC driver

3) Komponente i ključne klase
- `src/project/ConnectionProvider.java` — centralna DB konekcija (hardkodirani connection string `jdbc:mysql://localhost:3306/hotel3`).
- `src/project/Select.java` — helper za SELECT upite, vraća ResultSet.
- `src/project/InsertUpdateDelete.java` — helper za INSERT/UPDATE/DELETE.
- `src/project/tables.java` — skripta za kreiranje osnovnih tablica `users`, `room`, `customer`.
- `login.java` — autentikacija korisnika (admin backdoor: email=hms, password=admin).
- `manageRoom.java` — pregled i dodavanje soba.
- `CustomerCheckIn.java` — odabrati sobu, oznaciti kao Booked i insert u `customer`.
- `CustomerCheckOut.java` — izračunati broj dana, ukupnu cijenu, ažurirati `customer`, postaviti room na Not Booked i generirati PDF račun putem iText.

4) Baza podataka — shema (preuzeto iz `tables.java`)

SQL (sažeto):
```plantuml
@startuml
note "Tablica users" as U
note "users(name varchar(200), email varchar(200), password varchar(50), securityQuestion varchar(500), answer varchar(200), address varchar(200), status varchar(20))" as NU
note "room(roomNo varchar(10), roomType varchar(200), bed varchar(200), price int, status varchar(20))" as NR
note "customer(id int, name varchar(200), mobileNumber varchar(20), nationality varchar(200), gender varchar(50), email varchar(200), idProof varchar(200), address varchar(500), checkIn varchar(50), roomNo varchar(10), bed varchar(200), roomType varchar(200), pricePerDay int, numberOfDaysStay int, totalAmount varchar(200), checkout varchar(50))" as NC
@enduml
```

Preporuke:
- Koristiti DATE ili DATETIME za polja `checkIn` i `checkout` (trenutno varchar).
- Koristiti DECIMAL(10,2) za novčane vrijednosti (`price`, `pricePerDay`, `totalAmount`).
- Lozinke ne čuvati u plain-textu — koristiti hash (bcrypt/argon2).

5) Tokovi i sekvencijski opisi
- Prijava (login):
  1. UI prima email i password.
  2. Ako email/password == admin backdoor => otvara adminHome.
  3. Inače izvršava SELECT na `users` i osigurava `status='false'` za odobrene korisnike.

- Check-in:
  1. UI bira `bed` i `roomType`.
  2. UI dohvaća listu soba iz `room` gdje `bed`, `roomType` i `status='Not Booked'`.
  3. Odaberena roomNo se koristi za insert u `customer` i update `room.status='Booked'`.

- Check-out:
  1. Unese se roomNo, dohvaća se aktivni `customer` zapis (checkout is NULL).
  2. Izračunava se broj dana; ukupna cijena = days * pricePerDay.
  3. Ažurira se `customer` postavljanjem `numberOfDaysStay`, `totalAmount`, `checkout`.
  4. Update `room.status='Not Booked'`.
  5. Generira se PDF račun (iText), sprema se na disk i po potrebi otvara.

6) UML dijagrami (PlantUML izvor)
- U repozitorij dodao sam PlantUML fajlove u `docs/diagrams/`:
  - `class_diagram.puml` — dijagram klasa (UI klase + project helpers).
  - `seq_checkin.puml` — sekvenca za Check-In.
  - `seq_checkout.puml` — sekvenca za Check-Out.
  - `deployment.puml` — jednostavan deployment (desktop app, lokalna MySQL baza).

Kako renderirati:
- Ako imate PlantUML: `plantuml class_diagram.puml` će generirati PNG/SVG.
- Alternativno koristite online PlantUML renderer ili VSCode PlantUML plugin.

7) Sigurnost i problemi (detaljno)
- SQL injection: gotovo svi SQL upiti su sastavljeni konkatenacijom stringova. Zamijeniti sa PreparedStatement i parametriziranim upitima.
- Lozinke: treba ih hashirati i umjesto plaintext uspoređivati hash.
- Konekcijski string i privilegije: izbjegavati root; napraviti DB user s ograničenim privilegijama.
- Hardkodirane putanje (npr. PDF path = `D:\`) i dimenzije UI-ja — učiniti konfigurabilnim.
- Error handling: vratiti/propagirati iznimke ili koristiti log (SLF4J/Log4j) umjesto JOptionPane za razvojne greške.

8) Preporuke za refaktor i nadogradnju
- Introducirati sloj DAO s PreparedStatements.
- Koristiti model klase (POJO) za `Room`, `Customer`, `User`.
- Centralizirati konfiguraciju u `config.properties` ili varijable okoline.
- Zamijeniti AbsoluteLayout responzivnim layoutom ili koristiti moderniji desktop framework (JavaFX) za buduće UI poboljšanje.
- Dodati testove (jedinične i integracijske) za DB sloj.

9) Kako pokrenuti (koraci)
1. Instalirati JDK 11+.
2. Instalirati MySQL, napraviti bazu `hotel3`.
3. Pokrenuti `src/project/tables.java` iz IDE-a ili izvršiti SQL skriptu (iz `tables`).
4. Provjeriti `ConnectionProvider` i podesiti korisničke podatke.
5. Pokrenuti `dist/HotelManagement.jar` ili iz IDE pokrenuti `login.main`.

10) Dodatne datoteke u repozitoriju
- `docs/diagrams/*.puml` — PlantUML izvori (dodano).
- `docs/TECHNICAL_DOCUMENTATION.md` — ovaj fajl.

----------------------------------------------
Ako želite, mogu:
- Renderirati PNG/SVG dijagrame i dodati ih u `docs/diagrams/` (trenutno sam dodao PlantUML izvore).
- Napraviti README.md s uputama za deploy ili SQL skriptu za inicijalizaciju baze.

