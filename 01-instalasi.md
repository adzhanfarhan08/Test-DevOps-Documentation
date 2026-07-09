# Instalasi

## Nginx
```bash
sudo apt install nginx -y
sudo systemctl enable --now nginx
```

## PHP 8.3
```bash
sudo apt install php8.3-fpm php8.3-mysql php8.3-xml php8.3-mbstring php8.3-curl php8.3-zip php8.3-bcmath php8.3-gd php8.3-intl -y
sudo systemctl enable --now php8.3-fpm
```

## MySQL
```bash
sudo apt install mysql-server -y
sudo systemctl enable --now mysql
sudo mysql_secure_installation
```

## Composer
```bash
sudo apt install composer -y
```

## SSL (Certbot)
```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d domain.com
```

## Node.js 22
```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install nodejs -y
```

## Fail2ban
```bash
sudo apt install fail2ban -y
sudo systemctl enable --now fail2ban
```
