# Security Checklist

- [x] UFW aktif — port 4422(SSH), 80(HTTP), 443(HTTPS)
- [x] SSH non-default port (4422)
- [x] MySQL bind 127.0.0.1 only
- [x] Nginx versi disembunyikan (server_tokens off)
- [x] Fail2ban aktif
- [x] File info.php dihapus
- [x] HTTPS via Let's Encrypt
- [ ] Update rutin (auto security updates)
- [ ] Audit log mingguan
- [ ] Backup offsite

## UFW
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 4422/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable
```
