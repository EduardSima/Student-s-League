# Student's League

Student's League is a web application for managing a sports competition between faculty teams. It provides public competition and tournament pages, student pages, and an administration area for managing the data.

## Features

- Student and administrator authentication;
- competition and match listings;
- preliminary standings and tournament brackets populated with teams and scores from the database;
- student profiles with team match schedules;
- statistics;
- management of teams, students, faculties, sports, phases, and matches.

## Technologies and requirements

- PHP with the `mysqli` extension;
- MySQL or MariaDB with InnoDB support;
- Apache (included with XAMPP);
- a web browser.

The project does not require Composer, npm, or any separately installed PHP/JavaScript dependencies.

## Project structure

```text
dev/
├── admin.php                 # Administration panel
├── check.php                 # Authentication
├── check_modify.php          # Routes to CRUD actions
├── connection.php            # Database connection and application URL
├── delete.php                # Deletes records from the administration area
├── index.php                 # Home page
├── insert.php                # Adds records from the administration area
├── login.php                 # Login form
├── logout.php                # Ends the session
├── preliminary.php           # Preliminary standings and matches
├── profile.php               # Student profile and team matches
├── sport_tournaments.php     # Competitions and match search by time interval
├── stats.php                 # Statistics
├── tournament.php            # Knockout-stage bracket
├── update.php                # Updates records from the administration area
├── students_league_db.sql    # Database schema and initial data
├── screenshots/              # Screenshots of the app
├── css/                      # Page stylesheets
├── fonts/                    # Fonts used by the interface
└── images/                   # Logos, backgrounds, and sport images
```

## Run locally with XAMPP

1. Install XAMPP and copy the project into its web root, for example:

   ```text
   C:\xampp\htdocs\dev
   ```

2. Open the XAMPP Control Panel and start **Apache** and **MySQL**.

3. Open phpMyAdmin at [http://localhost/phpmyadmin](http://localhost/phpmyadmin).

4. Create a database named `students_league_db` using the `utf8mb4` character set and `utf8mb4_unicode_ci` collation.

5. Select the newly created database from the left-hand menu, open the **Import** tab, choose `students_league_db.sql` from the project folder, and click **Import** / **Go**. The dump contains the tables, relationships, and initial data; import it into an empty database.

6. Check the connection settings in `connection.php`. The default configuration uses the `localhost` server, the `root` user, an empty password, and the `students_league_db` database. If MySQL is configured with a different user or password, update these values.

7. Open the application at [http://localhost/dev/](http://localhost/dev/). If you used a different folder name under `htdocs`, replace `dev` in the URL.

## Local login

- The test administrator credentials are defined directly in `check.php` as username `admin` and password `admin`.
- To log in as a student, use the email address and password from a test record in the `studenti` table.

These credentials are for local development only. Do not use them in a public application.

## Database

The dump creates the following tables:

- `studenti`, `facultati`, `echipe`;
- `sporturi`, `echipe_sporturi`;
- `faze`, `meciuri`.

Team IDs in a match can be `NULL`; the interface displays `TBA` when a team has not been determined yet. In administration forms, leaving a team field empty or entering `TBA` creates an empty slot. When editing a match, entering `TBA` clears that team, while leaving the field empty keeps its current value.

## Important notes

- The SQL file contains test data. Do not use the initial data as real-world data.
- The current authentication stores passwords in plain text and defines administrator credentials in the source code.
- `connection.php` contains local connection settings. Do not commit real passwords to Git or expose a public database configuration.
- Back up an existing database before importing the dump; it is intended to initialize an empty database.

## Screenshots

![HomePage](/screenshots/1.home.png)
![Tournaments](/screenshots/2.tournaments.png)
![Preliminary](/screenshots/4.preliminary.png)
![TournamentFootball](/screenshots/5.tournament-football.png)
![StudentProfile](/screenshots/7.student-profile.png)

