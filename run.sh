#!/bin/bash
# ============================================================
#  Smart University AMS — Build and Run  (Maven + JavaFX)
# ============================================================
echo ""
echo "============================================================"
echo "  Smart University Academic Management System"
echo "  JavaFX + Oracle JDBC  |  Maven Build"
echo "============================================================"
echo ""

# Check Java
if ! java -version &>/dev/null; then
    echo "ERROR: Java not found. Install JDK 17+."
    exit 1
fi

# Check Maven
if ! mvn -version &>/dev/null; then
    echo "ERROR: Maven not found. Install from https://maven.apache.org/"
    exit 1
fi

# Check JDBC jar
if [ ! -f "lib/ojdbc8.jar" ]; then
    echo "ERROR: lib/ojdbc8.jar not found!"
    exit 1
fi

echo "[1/2] Compiling..."
mvn clean compile -q || { echo "Compilation FAILED."; exit 1; }

echo "[2/2] Launching..."
mvn javafx:run
