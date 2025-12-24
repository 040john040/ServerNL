# Nederlandse FiveM Roleplay Server

## Overzicht

Dit is een volledig custom Nederlandse FiveM server met een realistische economie gebaseerd op het Nederlandse economische systeem. De server bevat **311+ custom scripts** voor een complete roleplay ervaring.

## Kenmerken

### Economie Systeem (Nederlandse Basis)
- **Realistische lonen**: Gebaseerd op Nederlandse minimumloon (€12,40/uur)
- **Belastingsysteem**:
  - Inkomstenbelasting met Nederlandse belastingschijven (36,93% en 49,50%)
  - Motorrijtuigenbelasting (€25-€200 per maand)
  - BTW (21% hoog tarief, 9% laag tarief)
  - Sociale premies (27,65%)
- **Bank Systeem**: Nederlandse IBAN, storten, opnemen, overmaken
- **Bedrijven**: Eigen bedrijf starten en runnen
- **Hypotheek**: Realistische hypotheekrente (4,5%)
- **Verzekeringen, aandelen en crypto**

### Core Features
- Multi-character systeem (tot 5 karakters)
- BSN (Burgerservicenummer) systeem
- Nederlandse telefoonnummers (06-formaat)
- Kenteken systeem (Nederlandse kenteken formats)
- Uitgebreide inventaris (50kg max, 40 slots)
- Realistische voertuig schade en fuel systeem

### Jobs - Legaal (30+)
- **Hulpdiensten**: Politie, Ambulance, ANWB
- **Transport**: Taxi, Buschauffeur, Treinmachinist
- **Industrie**: Mijnwerker, Bouwvakker, Haven werker
- **Dienstverlening**: Slager, Bakker, Ober, Barman
- **Overheid**: Rechter, Advocaat, Burgemeester
- **En veel meer...**

### Jobs - Illegaal
- **Drugs**: Wiet, Cocaine, Meth, XTC productie
- **Overvallen**: Winkels, Juwelier, Banken (Fleeca & Pacific)
- **Voertuigen**: Autodiefstal, Choppen
- **Overig**: Inbraak, Hacking, Witwassen

### Politie Systeem
- MDT (Mobile Data Terminal)
- Dispatch systeem
- Boetes (realistische Nederlandse boetes €35-€5000)
- Celstraffen
- Bewijs verzameling
- Camera systeem
- Kenteken check
- Inbeslagname

### Voertuigen (65+ scripts)
- Garage systeem
- Voertuigbelasting en APK
- Benzine systeem (€2,15/L)
- Schade systeem (motor, body, banden)
- Parkeer systeem met boetes
- Verhuur (auto, boot, fiets, scooter)
- Custom garages voor jobs en gangs

## Installatie

### Vereisten
- FiveM Server (laatste versie)
- MySQL/MariaDB database
- oxmysql resource

### Setup

1. **Database Configureren**
   ```bash
   mysql -u root -p nl_fivem < resources/[core]/nl-database/database.sql
   ```

2. **Server.cfg Aanpassen**
   - Verander `sv_licenseKey` naar jouw FiveM licentie key
   - Pas de database connection string aan

3. **Server Opstarten**
   ```bash
   ./FXServer +exec server.cfg
   ```

## Resource Structuur

**Totaal: 311+ Custom Scripts**

- **Core** (8): Framework, database, multicharacter, spawn management
- **Economie** (14): Bank, belasting, bedrijven, crypto, aandelen
- **Jobs** (45+): Politie, ambulance, taxi, en veel meer
- **Vehicles** (30+): Garage, schade, benzine, verhuur
- **Housing** (9): Woningen, appartementen, hypotheek
- **Shops** (21): Supermarkten, kleding, hardware, etc.
- **Illegal** (28): Drugs, overvallen, gangs
- **Emergency** (21): Politie, ambulance, ANWB systemen
- **Gameplay** (70+): Emotes, telefoon, casino, racing
- **UI** (11): HUD, notifications, menus
- **Maps** (8): MLO's voor belangrijke locaties
- **Events** (6): Seizoensgebonden events

## Economie Instellingen

### Startgeld
- Bank: €5.000
- Cash: €500

### Minimum loon
€12,40 per uur (Nederlands minimumloon 2024)

### Belastingschijven
- Tot €73.031: 36,93%
- Boven €73.031: 49,50%
- Sociale premies: 27,65%

### BTW Tarieven
- Hoog: 21%
- Laag: 9%
- Geen: 0%

---

**Versie**: 1.0.0
**Laatste Update**: 2025-12-24
**Totaal Scripts**: 311+
**Nederlandse Economie**: ✓
