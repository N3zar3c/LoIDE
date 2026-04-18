# LoIDE Docker Compose
Quickly setup and run a [LoIDE](https://demacs-unical.github.io/LoIDE/) instance

## Components
- [LoIDE-PWA](https://github.com/DeMaCS-UNICAL/LoIDE-PWA)
    - Integrated Development Environment (IDE) for Logic Programming developed as a Progressive Web App (PWA)
- [LoIDE-API-Server](https://github.com/DeMaCS-UNICAL/LoIDE-API-Server)
    - API server that acts as an intermediary between LoIDE clients and server-side executors
- [PythonESE](https://github.com/DeMaCS-UNICAL/PythonESE)
    - Python web app to execute logic programs with different solvers, using the [EmbASP](https://github.com/DeMaCS-UNICAL/EmbASP) framework

## Requirements
- Docker
- Docker Compose

## Setup
Clone this repository
```
git clone --recurse-submodules https://github.com/N3zar3c/LoIDE.git
```
Build docker images
```
bash build.sh
```
Download solvers
```
bash get_solvers.sh
```
Run docker compose
```
docker compose up -d
```
To stop it run
```
docker compose down
```

By default, the web app will be accessible at ``localhost:9000``