# Troubleshooting

## 502 Bad Gateway
```bash
systemctl status php8.3-fpm
tail -f /var/log/php8.3-fpm.log
```

## 403 Forbidden
```bash
ls -la /var/www/domain/public/
sudo chown -R www-data:www-data /var/www/domain
```

## CSS/JS Laravel Rusak
```bash
ls public/build/
npm install && npm run build
```

## Upload Gagal
```bash
grep upload_max_filesize /etc/php/8.3/fpm/php.ini
sudo systemctl reload php8.3-fpm
```

## MySQL Access Denied
```bash
sudo mysql -e "GRANT ALL ON db.* TO 'user'@'localhost'; FLUSH PRIVILEGES;"
```

## Storage Laravel Tidak Bisa Nulis
```bash
sudo chown -R www-data:www-data storage bootstrap/cache
sudo chmod -R 775 storage bootstrap/cache
```
