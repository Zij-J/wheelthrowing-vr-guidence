# Docker Compose Build Record

After `docker compose up --build`

| Stage              | Explaination                                                                                      |
| ------------------ | ------------------------------------------------------------------------------------------------- |
| Docker engine      | Starts Docker Desktop and its Linux engine to provide the container runtime.                      |
| Aruco base         | Builds the Aruco service image using Microsoft OpenJDK 17 as the Java base.                       |
| RotGS dependencies | Installs the RotGS Python environment with a compatible Open3D version and cached dependencies.   |
| Container startup  | Starts the RotGS container, replacing any stale container with the required name.                 |
| Aruco submodule    | Builds the checked-out Aruco source, including its POST receiver integration and network manifest settings. |
| Gradle             | Supplies and caches Gradle 8.13 for building the Android project.                                 |
| APK build          | Builds and assembles the Android debug APK after validating the manifest and sources.             |

## Verification

| Item        | Actual result                                             |
| ----------- | --------------------------------------------------------- |
| Aruco image | Built                                                     |
| RotGS image | Built                                                     |
| RotGS       | Running; `8000:8000` mapped                               |
| Aruco build | `BUILD SUCCESSFUL`; container exited `0`                  |
| APK         | `shared/app-debug.apk`, 29,225,339 bytes, 473 ZIP entries |

## Build-Used Files

- `docker-compose.yml`: build contexts, mounts, ports, caches, and startup commands.
- `docker/aruco/Dockerfile`: Microsoft OpenJDK and Android SDK packages.
- `repos/aruco`: Git submodule containing the Android source, POST receiver integration, and network manifest settings.
- `docker/rotgs/Dockerfile`: CUDA, Python dependencies, Open3D pin, and RotGS submodules.
- `repos/rotgs/receiver.py`: atomic JSON POST receiver on port 8000.
- `README.md`: user entry point linked to this record.
