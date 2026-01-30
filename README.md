# HotelManagement

Desktop Java Swing aplikacija za upravljanje hotelom (prijava, upravljanje sobama, check-in, check-out, generiranje PDF računa).

Sadržaj repozitorija:
- `src/` — izvori Java (NetBeans GUI builder)
- `dist/` — izgrađeni JAR i biblioteke
- `docs/` — tehnička dokumentacija i UML izvori

Brzi start:
1. Instalirajte JDK (11+).
2. Instalirajte MySQL i kreirajte bazu `hotel3`.
3. Pokrenite SQL skriptu `docs/init_db.sql` (ili pokrenite `src/project/tables.java` iz IDE-a) da kreirate tablice.
4. Provjerite DB konekciju u `src/project/ConnectionProvider.java`.
5. Pokrenite aplikaciju: `java -jar dist/HotelManagement.jar`

Napomene o sigurnosti i postavkama:
- Promijenite root pristup (ConnectionProvider) u korisnika s ograničenim privilegijama.
- Lozinke u bazi trenutno su u plain-textu — preporučeno je hashiranje.
- Konfigurirajte putanju za PDF u `CustomerCheckOut.java` ili omogućite konfiguracijsku datoteku.

