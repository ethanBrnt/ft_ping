# ft_ping — Utilitaire Réseau ICMP en C

Réimplémentation de la commande Unix `ping` permettant de tester l'accessibilité d'un hôte distant et de mesurer la latence réseau via le protocole **ICMP**.

### Fonctionnement technique
- **Raw Sockets (`SOCK_RAW`) :** forgeage manuel des paquets **ICMP Echo Request** (`Type 8`, `Code 0`) et parsing des réponses **ICMP Echo Reply** (`Type 0`) avec extraction de l'en-tête IPv4.
- **Intégrité :** calcul du *checksum* Internet (complément à un sur 16 bits selon la RFC 1071).
- **Résolution DNS & Statistiques :** résolution de noms via `getaddrinfo`, gestion des signaux (`SIGALRM` pour la cadence d'envoi, `SIGINT` pour le bilan final : paquets transmis/reçus, taux de perte, RTT min/avg/max/mdev).

### Compilation & Exécution

```bash
make
sudo ./ft_ping -v example.com
```

### Stack
<kbd>C</kbd> <kbd>Raw Sockets</kbd> <kbd>ICMP / IPv4</kbd> <kbd>POSIX Signals</kbd> <kbd>Linux</kbd> <kbd>Makefile</kbd>
