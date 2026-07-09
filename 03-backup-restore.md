# Backup & Restore

## Backup
```bash
mkdir -p /backup
tar -czf /backup/wordpress-$(date +%Y%m%d).tar.gz /var/www/wp.adzhan.efs.my.id
tar -czf /backup/laravel-$(date +%Y%m%d).tar.gz /var/www/laravel.adzhan.efs.my.id
mysqldump -u root --all-databases > /backup/db-$(date +%Y%m%d).sql
```

## Restore
```bash
tar -xzf /backup/wordpress-20250709.tar.gz -C /
mysql -u root nama_db < /backup/db-20250709.sql
```

## Strategi (3-2-1)
- 3 salinan data
- 2 media berbeda (lokal + remote)
- 1 offsite

Cron: backup tiap jam 2 pagi
```
0 2 * * * /root/scripts/backup.sh
```
