#!/bin/bash
mkdir -p executables
echo "Downloading timeout..."
wget https://github.com/DeMaCS-UNICAL/PythonESE/releases/download/v0.1.0/timeout -O executables/timeout
chmod +x executables/timeout
echo "Downloading clingo..."
mkdir -p executables/clingo
wget https://github.com/DeMaCS-UNICAL/EmbASP-test-resources/blob/master/asp/executables/clingo/clingo_linux?raw=true -O executables/clingo/clingo
chmod +x executables/clingo/clingo
echo "Downloading dlv..."
mkdir -p executables/dlv
wget https://github.com/DeMaCS-UNICAL/EmbASP-test-resources/blob/master/asp/executables/dlv/dlv.x86-64-linux-elf-static.bin?raw=true -O executables/dlv/dlv
chmod +x executables/dlv/dlv
echo "downloading dlv2..."
mkdir -p executables/dlv2
wget https://github.com/DeMaCS-UNICAL/EmbASP-test-resources/blob/master/asp/executables/dlv2/dlv2.linux.64?raw=true -O executables/dlv2/dlv2
chmod +x executables/dlv2/dlv2
echo "downloading idlv..."
mkdir -p executables/idlv
wget https://github.com/DeMaCS-UNICAL/EmbASP-test-resources/blob/master/datalog/executables/idlv/idlv.linux.64?raw=true -O executables/idlv/idlv
chmod +x executables/idlv/idlv