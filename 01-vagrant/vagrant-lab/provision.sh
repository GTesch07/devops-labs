#!/bin/bash
set -e

echo "Executando setup..."

# Instala o Apache (familia RHEL: pacote e servico se chamam httpd)
dnf install -y httpd > /dev/null

# Copia a pagina da pasta compartilhada /vagrant para a raiz do Apache
cp -R /vagrant/html/* /var/www/html/

# Libera HTTP no firewall, se ele estiver ativo
if systemctl is-active --quiet firewalld; then
  firewall-cmd --permanent --add-service=http > /dev/null
  firewall-cmd --reload > /dev/null
fi

# Sobe o Apache agora e garante na inicializacao
systemctl enable --now httpd

echo "Setup concluido: abra http://localhost:8080 no Windows"
