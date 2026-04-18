#!/bin/bash
echo "Building LoIDE-PWA..."
cd LoIDE-PWA
docker build --build-arg APP_VERSION=$(node -p "require('./package.json').version") -t loide-pwa .
if [ $? -ne 0 ]; then
  echo "Failed to build LoIDE-PWA."
  exit 1
fi
cd ..

echo "Building LoIDE-API-Server..."
cd LoIDE-API-Server
docker build -t loide-api .
if [ $? -ne 0 ]; then
  echo "Failed to build LoIDE-API-Server."
  exit 1
fi
cd ..

echo "Building PythonESE..."
source venv/bin/activate
cd PythonESE
patch < ../scm_fallback.patch
docker build -t python-ese .
if [ $? -ne 0 ]; then
  echo "Failed to build PythonESE."
  exit 1
fi
cd ..

echo "Build completed."