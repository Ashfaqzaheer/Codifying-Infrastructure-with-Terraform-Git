#!/bin/bash

apt update -y 
apt install -y apache2
systemctl start apache2 
systemctl enable apache2

echo "hello from terraform" > var/www/html/index.html


#!/bin/bash

apt update -y
apt install -y apache2 lvm2


pvcreate /dev/xvdb
vgcreate my_vg /dev/xvdb
lvcreate -L 5G -n my_lv my_vg

mkfs.ext4 /dev/my_vg/my_lv
mkdir data
mount /dev/my_vg/my_lv data

echo "/dev/my_vg/my_lv /data ext4 defaults 0 0" >> /etc/fstab

systemctl start apache2
systemctl enable apache2