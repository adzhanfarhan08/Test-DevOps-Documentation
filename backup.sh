#!/bin/bash
DATE=$(date +%Y%m%d-%H%M)
DIR="/backup"
mkdir -p $DIR
tar -czf $DIR/wp-$DATE.tar.gz /var/www/wp.adzhan.efs.my.id
tar -czf $DIR/laravel-$DATE.tar.gz /var/www/laravel.adzhan.efs.my.id
mysqldump -u root --all-databases > $DIR/db-$DATE.sql
find $DIR -name "*.tar.gz" -mtime +7 -delete
find $DIR -name "*.sql" -mtime +7 -delete
