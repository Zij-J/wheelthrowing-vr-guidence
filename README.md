# Setup

```sh
git clone --recurse-submodules <project-url>
docker compose up --build
```

This starts the RotGS container and prepares the Aruco APK.

See [build_process_record](docs/build_process_record.md) for detailed build steps and verifications.

### Run the Project
1. do 
    ```
    docker desktop start
    docker compose up
    ```
2. With Android USB debugging enabled, install `shared\app-debug.apk` on your Android device:
   ```powershell
   adb devices
   adb install -r .\shared\app-debug.apk
   ```
3. Get a 4*4 ArUco marker 0-5   
    any online generator will do, e.g. https://calibrx.io/aruco-marker-generator/   
    (test size: 35mm)

4. surround the marker with a circle
    
    Confirm that `CALIBRATION READY` is reached and at least three markers remain visible. The app only sends data after its axis estimator is ready.

5. Connect the Android phone and Windows computer to the same LAN. The app is currently built with the hard-coded server address `http://192.168.50.44:8000`.

   Find the Windows computer's IPv4 address:

   ```powershell
   ipconfig
   ```

   If it is not `192.168.50.44`, change the URL in [MainActivity.java](repos/aruco/app/src/main/java/com/angletracker/phone/MainActivity.java), rebuild the APK, and reinstall it:

   ```powershell
   docker compose up --build aruco
   adb install -r .\shared\app-debug.apk
   ```

6. Verify that data is arriving on the host:
   ```
   .\shared\rotation.json
   ```
    A successful payload has this shape:
    ```json
    {
    "measuring": true,
    "accumulated_deg": 12.345,
    "speed_deg_s": 8.25,
    "center": [0.1234, -0.0567, 0.8912],
    "axis": [0.0123, 0.9876, -0.1234],
    "t_ns": 123456789
    }
    ```


# Development

Edit files in `repos/`, commit each repository's changes inside that directory, then commit the updated submodule pointer in the parent project:
```sh
git -C repos/aruco add <files>
git -C repos/aruco commit -m "Describe Aruco change"
git add repos/aruco
git commit -m "Update Aruco submodule"
```
- `-C`: change `git`'s working directory
- more conveniently:
    ```sh
    git submodule foreach 'git add .; git commit -m "..."'
    git add .
    git commit -m "..."
    ```
   **Use `commit.bat "..."` to commit all + push to remote (origin, current branch)**

Restart only the affected service after editing:

```sh
docker compose restart aruco
docker compose restart rotgs
```

### Adding submodules

1. forks remote submodules (otherwise push will fail)
2. add the submodule
    ```sh
    git submodule add <repository-url> repos/<name>
    ```


