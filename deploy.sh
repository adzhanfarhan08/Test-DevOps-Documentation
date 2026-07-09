#!/bin/bash
SITE=$1; REPO=$2; BRANCH=${3:-main}
case $SITE in
  wordpress) TARGET="/var/www/wp.adzhan.efs.my.id" ;;
  laravel)   TARGET="/var/www/laravel.adzhan.efs.my.id" ;;
  *) echo "usage: $0 <wordpress|laravel> <repo> [branch]"; exit 1 ;;
esac
cd $TARGET
sudo -u www-data git fetch origin $BRANCH
sudo -u www-data git reset --hard origin/$BRANCH
if [ "$SITE" = "laravel" ]; then
  sudo -u www-data composer install --no-dev --no-interaction
  sudo -u www-data php artisan migrate --force
  sudo -u www-data php artisan config:cache
  sudo -u www-data npm install && sudo -u www-data npm run build
fi
sudo chown -R www-data:www-data $TARGET
sudo systemctl reload php8.3-fpm
