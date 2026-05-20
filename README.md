# Smart University Academic Management System
## JavaFX + Oracle JDBC + Maven

---

## Project Structure

```
smart_university/
├── pom.xml                          ← Maven build file (THE KEY FILE)
├── run.bat                          ← Windows: compile + run
├── run.sh                           ← Linux/Mac: compile + run
├── lib/
│   └── ojdbc8.jar                   ← Oracle JDBC driver
├── sql/
│   ├── 01_DDL.sql                   ← Run first in SQL Developer
│   ├── 02_sample_data.sql           ← Run second
│   └── 03_queries.sql               ← Reference queries
├── plsql/
│   └── 04_plsql.sql                 ← PL/SQL procedures, triggers, views
└── src/main/
    ├── java/com/university/
    │   ├── ui/MainApp.java          ← JavaFX Application (main class)
    │   ├── dao/StudentDAO.java      ← DB access for students/courses etc
    │   ├── dao/AssessmentDAO.java   ← DB access for assessments/marks
    │   ├── model/Student.java       ← POJO
    │   ├── model/Course.java        ← POJO
    │   ├── model/Instructor.java    ← POJO
    │   ├── model/Department.java    ← POJO
    │   ├── model/Assessment.java    ← POJO
    │   └── util/DBConnection.java   ← Oracle JDBC singleton
    └── resources/
        └── style.css                ← JavaFX CSS (table headers, rows etc)
```

---

## Prerequisites

| Tool     | Version   | Download |
|----------|-----------|----------|
| JDK      | 17+       | https://adoptium.net |
| Maven    | 3.8+      | https://maven.apache.org |
| Oracle XE| 11g/19c/21c | Already installed |

---

## Step 1 — Run SQL in SQL Developer

Execute these files **in order** (use F5 / Run Script in SQL Developer):

1. `sql/01_DDL.sql`         → Creates all 13 tables
2. `sql/02_sample_data.sql` → Inserts sample data
3. `plsql/04_plsql.sql`     → Creates triggers, procedures, functions, views

---

## Step 2 — Build and Run

### Windows
```
Double-click run.bat
```
OR from command line:
```cmd
cd smart_university
mvn javafx:run
```

### Linux / Mac
```bash
chmod +x run.sh
./run.sh
```

---

## Step 3 — Login Dialog

When the app starts, a login dialog appears. Enter:
- **JDBC URL**: `jdbc:oracle:thin:@localhost:1521:XE`
- **Username**: `system` (or your schema user)
- **Password**: your Oracle password

---

## IntelliJ IDEA Setup (Recommended)

1. File → Open → select the `smart_university/` folder
2. IntelliJ detects the `pom.xml` automatically — click "Load Maven Project"
3. Right-click `MainApp.java` → Run (or use the Maven toolbar: `javafx:run`)

---

## VS Code Setup

1. Install "Extension Pack for Java" and "Maven for Java"
2. Open the `smart_university/` folder
3. In the Maven sidebar: `smart-university-ams` → Plugins → javafx → `javafx:run`

---

## How Maven + JavaFX Works

JavaFX is not bundled with JDK 11+ so it must be declared as a Maven dependency.
The `pom.xml` pulls `javafx-controls` and `javafx-fxml` from Maven Central.
The `javafx-maven-plugin` handles the `--module-path` arguments automatically.
Oracle JDBC driver (`ojdbc8.jar`) is a `system`-scope dependency pointing to `lib/`.

---

## PL/SQL Objects Used

| Object | Type | Purpose |
|--------|------|---------|
| `proc_compute_grades` | Procedure | Computes weighted total → letter grade → UPDATE takes |
| `proc_enroll_student` | Procedure | Enrolls student with prerequisite check |
| `proc_add_assessment` | Procedure | Adds assessment with weightage validation |
| `proc_enter_marks`    | Procedure | INSERT or UPDATE marks |
| `fn_weighted_total`   | Function  | SUM((marks/max)*weightage) |
| `fn_letter_grade`     | Function  | Numeric → O/A+/A/B+/B/C/F |
| `fn_check_prereq`     | Function  | Checks student has completed prerequisites |
| `trg_validate_marks`  | Trigger   | marks_obtained ≤ max_marks |
| `trg_validate_weightage` | Trigger | Total section weightage ≤ 100% |
| `trg_update_tot_cred` | Trigger   | Auto-update student credits on grade |
| `trg_no_dup_enrollment` | Trigger | Prevent duplicate enrollment |
| `v_student_performance` | View   | Student × course performance summary |
| `v_section_enrollment`  | View   | Section enrollment with instructor |

---

## Troubleshooting

**`mvn` not found**
→ Add Maven's `bin/` folder to your system PATH

**`java.lang.UnsupportedClassVersionError`**
→ You need JDK 17+. Check with `java -version`

**Connection failed / ORA-01017**
→ Wrong password. Fix in the login dialog when the app starts.

**ORA-12541: no listener**
→ Oracle service is not running:
```
Windows: Services → OracleServiceXE → Start
         OR: net start OracleServiceXE
```

**ORA-00942: table or view does not exist**
→ Run the SQL files in Step 1 first.

**JavaFX class not found**
→ Run via `mvn javafx:run` not `java -jar`. The plugin sets up the module path.
