# Konfigurasi Nginx

## WordPress
```nginx
server {
    listen 80;
    server_name wp.adzhan.efs.my.id;
    root /var/www/wp.adzhan.efs.my.id;
    index index.php index.html index.htm;

    location / {
        try_files $uri $uri/ /index.php?$args;
    }
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.3-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }
    location ~ /\.ht { deny all; }
}
```

## Laravel
```nginx
server {
    listen 80;
    server_name laravel.adzhan.efs.my.id;
    root /var/www/laravel.adzhan.efs.my.id/public;
    index index.php index.html index.htm;

    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-XSS-Protection "1; mode=block";
    add_header X-Content-Type-Options "nosniff";

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.3-fpm.sock;
        fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
        include fastcgi_params;
    }
    location ~ /\.(env|git|svn) { deny all; }
}
```

## PHP Tuning
```ini
pm = dynamic
pm.max_children = 10
pm.start_servers = 4
pm.min_spare_servers = 2
pm.max_spare_servers = 3

memory_limit = 512M
post_max_size = 100M
upload_max_filesize = 100M
```
