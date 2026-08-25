#!/bin/bash

shelllocal="$(pwd)"
export shelllocal

echo "Patch para instalação dos pacotes do Hamster DX NITGEN FDU06 - OFFLINE."

sleep 10

unzip -q eNBioBSP-SDK-linux-v5.3.0.1.zip

sleep 10

chmod 755 -R eNBioBSP-SDK-linux-v5.3.0.1/*

cd eNBioBSP-SDK-linux-v5.3.0.1/eNBSP.5.3.0.1_x64/ || exit

./install.sh

sleep 5

cp eNBSP/bin/*.* /Zanthus/Zeus/lib_u22/

ldconfig

sudo udevadm control --reload-rules

sudo udevadm trigger

sleep 10

sudo apt-get clean
sudo apt-get autoclean
sudo apt-get autoremove
sudo cp -rf "$shelllocal"/dependencias_deb/*.deb /var/cache/apt/archives
sudo apt install /var/cache/apt/archives/*.deb
sudo apt -f install

cd ../../

unzip -q Nitgen_HamsterDxLinuxDriver-main.zip

cd Nitgen_HamsterDxLinuxDriver-main/ || exit

# shellcheck disable=SC2035
chmod 755 -R *

make

./install-driver.sh

# shellcheck disable=SC2103
cd ..

cd eNBioBSP-SDK-linux-v5.3.0.1/ || exit

serial_content=$(<SERIAL.txt)

cd eNBSP.5.3.0.1_x64/ || exit

echo "$serial_content" | ./NBioBSP_Signer

echo "$serial_content"

echo "Script concluído com sucesso, reinicie seu PDV."

rm -rf "$shelllocal"/eNBioBSP-SDK-linux-v5.3.0.1 &>/dev/null
rm -rf "$shelllocal"/Nitgen_HamsterDxLinuxDriver-main &>/dev/null
