my name is om korade im gay 
# Secure Vehicle OTA Update Management System

A final-year project prototype built with C++ and Qt for managing over-the-air software updates for connected vehicles.

This project demonstrates the workflow used in real OTA platforms: authenticated access, vehicle readiness checks, package approval, hash verification, remote deployment, progress monitoring, deployment history, failure simulation, and rollback.

## Modules

1. **Admin Dashboard**
   - Qt Widgets GUI
   - Vehicle fleet table
   - OTA package selection
   - Deployment controls
   - Failure simulation
   - Deployment history
   - Role-based access

2. **C++ OTA Backend**
   - Vehicle and package management
   - SQLite persistence
   - Safety checks for battery and network signal
   - SHA-256 package verification
   - Deployment tracking
   - Rollback handling

3. **Vehicle Agent Simulator**
   - Console simulator for a connected car
   - Prints VIN, version, battery, signal, and readiness telemetry
   - Can be extended later to send data over HTTP/WebSocket

## Login Credentials

Use any of these demo accounts:

```text
admin / admin123
operator / operator123
viewer / viewer123
```

Roles:

- `Admin`: deploy, pause, resume, rollback, simulate failure
- `Operator`: deploy, pause, resume, simulate failure
- `Viewer`: monitor only

## What You Need To Install

### Required

1. **Qt 6 or Qt 5**
   - Install from: https://www.qt.io/download
   - Select:
     - Qt Widgets
     - Qt SQL
     - MinGW or MSVC compiler kit
     - Qt Creator

2. **CMake**
   - Already detected on your system.
   - Required for the recommended build flow.

3. **C++ Compiler**
   - Use the compiler kit installed with Qt.
   - MinGW is simpler for student projects.

### Recommended

4. **DB Browser for SQLite**
   - Useful to open `ota_manager.db` and show database tables during presentation.
   - Download: https://sqlitebrowser.org/

5. **Git**
   - For version control and final submission.

6. **Draw.io / diagrams.net**
   - For architecture, ER, and data-flow diagrams.

## Build With Qt Creator

1. Open `CMakeLists.txt` in Qt Creator.
2. Select a Qt 5 or Qt 6 desktop kit.
3. Build the project.
4. Run `VehicleOTAUpdateManager`.

The SQLite database file `ota_manager.db` is created automatically beside the executable.

## Build With CMake

```powershell
cmake -S . -B build
cmake --build build
.\build\VehicleOTAUpdateManager.exe
```

If Qt is not found, set `CMAKE_PREFIX_PATH` to your Qt installation. Example:

```powershell
cmake -S . -B build -DCMAKE_PREFIX_PATH="C:\Qt\6.7.2\mingw_64"
```

## Fix Missing Qt DLL Error

If Windows shows an error like:

```text
Qt6Widgets.dll was not found
```

the program is built correctly, but Windows cannot find the Qt runtime DLLs. Run:

```powershell
.\deploy_qt_runtime.bat
```

After that, start the app with:

```powershell
.\run_app.bat
```

For your current setup, the Qt runtime has already been deployed into:

```text
build\mingw
```

## Run Vehicle Agent Simulator

```powershell
.\build\VehicleAgentSimulator.exe VIN-AURX-0001
```

## Demonstration Flow

1. Login as `admin`.
2. Select a vehicle with enough battery and signal.
3. Select a compatible OTA package.
4. Click `Deploy`.
5. Show progress moving through downloading, installing, and verifying.
6. Show the deployment history record.
7. Simulate network loss or low battery.
8. Show the failure handling.
9. Use rollback as Admin.
10. Open the SQLite database to show persistent records.

## Final-Year Project Highlights

- C++ object-oriented backend
- Qt GUI frontend
- SQLite database persistence
- Role-based access control
- OTA package validation using SHA-256
- Vehicle safety checks before update
- Deployment history and audit trail
- Rollback mechanism
- Failure simulation
- Separate vehicle agent simulator

## Future Scope

- Replace simulator with real HTTP/WebSocket communication
- Add package upload from GUI
- Add digital signature verification using OpenSSL
- Add cloud deployment server
- Add real-time charts
- Add GPS/region-based rollout
- Add staged rollout/canary deployment
- Add test suite using Qt Test or GoogleTest
