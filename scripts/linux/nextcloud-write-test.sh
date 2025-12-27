\
sudo docker exec -u www-data nextcloud_app sh -lc 'touch /media/.nc_write_test && ls -lah /media/.nc_write_test && rm -f /media/.nc_write_test'
