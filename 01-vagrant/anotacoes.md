# Anotações — Vagrant

Curso: DevOps - Mão na massa! (Glaucio Guerra, Udemy)
Atualizado em 15/12/2026

## Versões: curso × atual (15/12/2026)

| Ferramenta | Curso | Atual | Instalar |
|---|---|---|---|
| Vagrant | 2.2.14 | 2.4.9 | a atual |
| vagrant-vbguest | 0.21 | 0.32.0 | só se precisar |

## ⚠️ Alerta: catálogo de boxes fecha em 31/12/2026

A HashiCorp está descontinuando o HCP Vagrant (o catálogo público
de boxes, antigo Vagrant Cloud): fim das operações em 31/12/2026.
O CLI continua existindo, mas baixar box pelo nome curto
(ex.: `bento/ubuntu-24.04`) pode parar de funcionar se o dono da
box não rehospedar em outro lugar.

Ação prática: baixar as boxes dos labs **antes de 31/12/2026** e
guardar cópia local dos arquivos `.box`, como ISOs.
Box já baixada no cache local continua funcionando.

## Primeiros passos (aula)

1. Criar a pasta no home: `~/devops-mao-na-massa`
2. Dentro dela, a pasta do lab: `vagrant-lab`

No PC pessoal (Windows), equivalente organizado:
`D:\DEV\vagrant-labs\curso-devops\vagrant-lab`
(o `apache-lab.zip` preparado é esse lab; extrair renomeando
a pasta para `vagrant-lab` para acompanhar a aula).

## Lab mão na massa: Apache

Objetivo da aula:
- Script de provisionamento instala o Apache e copia a página HTML
- Forward de porta para o Apache (guest 80 → host 8080)
- Share padrão `/vagrant`: a pasta do projeto no host aparece
  dentro da VM como `/vagrant`; o script copia
  `/vagrant/index.html` para `/var/www/html/index.html`

Versão preparada para o PC pessoal: `apache-lab.zip` nesta pasta
(box bento/ubuntu-24.04, IP 192.168.56.11). Se a box do curso for
CentOS/RHEL, o pacote muda de `apache2` (apt) para `httpd` (yum/dnf).

## Seção concluída (15/12/2026) — lab da aula, decodificado

O instrutor subiu o servidor web com **CentOS 7**:

- Pasta `~/devops-mao-na-massa/vagrant-lab`, com subpasta `html/`
  (arquivos do zip da videoaula: HTML/CSS/JS).
- `vagrant init` cria o Vagrantfile; ele limpa os comentários e deixa:
  - `config.vm.box = "centos/7"`
  - `config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"`
  - `config.vm.provision "shell", path: "provision.sh"`
- `provision.sh` (`#!/bin/bash`):
  - `echo` de setup
  - `yum install -y httpd > /dev/null` (`-y` porque não há console
    para confirmar durante o provisionamento)
  - `cp -R /vagrant/html/* /var/www/html/`
  - sobe o Apache (`systemctl start httpd`)
- Provisionamento só roda na primeira subida; baixar e subir de novo
  sem destruir não reaplica.
- `vagrant up` baixa a box se ainda não estiver no cache; SSH ganha
  forward padrão 22 → 2222, mas o caminho fácil é `vagrant ssh`.
- `vagrant status` mostra `running`; VM sobe headless, sem janela.
- Teste final: `http://localhost:8080` serve a página.
- Alerta Windows: desativar Hyper-V, que conflita com o VirtualBox.
  Cuidado: WSL2/Docker Desktop dependem do Hyper-V.
  Guilherme confirmou em 15/12/2026 que o Hyper-V já está
  desativado no PC pessoal dele.

### Atualização para o lab do Guilherme

CentOS 7 é EOL desde 30/06/2024 (sem updates; mirrors yum originais
desligados), então replicar igual hoje tende a quebrar no `yum`.
Equivalente atual, mesma família RHEL: box `bento/rockylinux-9`,
`dnf install -y httpd`, `systemctl enable --now httpd`, liberação
de HTTP no firewalld. Kit pronto: `vagrant-lab.zip` nesta pasta.
Baixar as boxes (ubuntu-24.04 e rockylinux-9) antes de 31/12/2026.

### Execução em 15/12/2026 (PC pessoal)

- Vagrant 2.4.9, VirtualBox 7.2.12, Hyper-V já desativado.
- Boxes no cache: `bento/rockylinux-9 202510.26.0`,
  `bento/ubuntu-24.04 202510.26.0` e `centos/7 2004.01`.
- Lab em `D:\DEV\devops-mao-na-massa\vagrant-lab`, com o `html/`
  do curso extraído.
- Primeiro `vagrant up`: VM subiu, mas o plugin vbguest tentou
  atualizar o Guest Additions (guest 7.2.4 × host 7.2.12) e falhou
  por não encontrar `kernel-devel` exato do kernel da box,
  abortando antes do provisionamento.
  Correção: `config.vbguest.auto_update = false` no Vagrantfile
  (guardado por `Vagrant.has_plugin?`) e `vagrant reload --provision`.
- Resultado: `curl.exe -I http://localhost:8080` retornou
  `HTTP/1.1 200 OK`, `Server: Apache/2.4.62 (Rocky Linux)`,
  servindo o `index.html` do curso (8.953 bytes).

## Pontos de atenção (slide da aula)

- Configurar o `.gitignore` para ignorar o diretório `.vagrant`
  - `.vagrant/` é estado local da VM criada (ID, chave SSH, IP).
    Receita (Vagrantfile) vai para o Git; estado, não.
- O comando `vagrant destroy` apaga a machine, não a box
  - Apaga a VM e o disco dela. A box continua no cache
    (`~/.vagrant.d/boxes`) e o próximo `vagrant up` é rápido.
- Após alterar o script de provisionamento, executar o destroy
  - É o jeito de testar do zero, como outra pessoa receberia.
  - Atalho quando só quer reaplicar: `vagrant provision`
    (não desfaz o que o script antigo fez).
- Instalação dos módulos vbguest
  - Plugin `vagrant-vbguest`: atualiza o Guest Additions dentro
    da VM para casar com o VirtualBox do host (pastas compartilhadas).
  - Boxes atuais (ex.: bento) já trazem Guest Additions; instalar
    o plugin só se houver problema de pasta compartilhada.
- Forward de portas obrigatoriamente acima de 1024
  - Vale para a porta do host (Windows): abaixo de 1024 exige
    privilégio e costuma conflitar. Ex.: guest 80 → host 8080.
  - `config.vm.network "forwarded_port", guest: 80, host: 8080`
- Toda alteração no Vagrantfile executar: `vagrant reload`
  - Reload = desliga e religa aplicando a nova configuração,
    sem apagar a VM. Mudança de box/disco pode exigir destroy.
