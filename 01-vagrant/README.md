# 01 — Vagrant

Primeira seção do curso DevOps - Mão na massa! (Udemy, Glaucio Guerra),
reproduzida com versões atuais.

## Labs

- [`vagrant-lab/`](vagrant-lab/) — VM Rocky Linux 9 com Apache
  provisionado por script, página copiada do share `/vagrant` e
  acesso via localhost:8080. O curso usa CentOS 7, que é EOL desde
  30/06/2024; Rocky 9 mantém a mesma família RHEL e os comandos.
- [`ubuntu-teste/`](ubuntu-teste/) — VM Ubuntu 24.04 descartável
  para testes rápidos, sempre pronta para `vagrant up`.

## Conceitos trabalhados

- Box, provider, Vagrantfile e provisionamento
- Infraestrutura como código: ambiente reproduzível com um comando
- Share padrão `/vagrant` e forward de portas
- Ciclo de vida: `up`, `ssh`, `halt`, `reload`, `provision`, `destroy`
- `.gitignore` para o estado local (`.vagrant/`)

Anotações completas da seção: [`anotacoes.md`](anotacoes.md).
