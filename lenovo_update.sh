sudo apt update && sudo apt install fwupd  
fwupdmgr --version
sudo fwupdmgr refresh --force

sudo fwupdmgr get-updates
sudo fwupdmgr update



# Si falla
# sudo rm -rf /var/cache/fwupd
# sudo fwupdmgr refresh --force
# sudo fwupdmgr update
