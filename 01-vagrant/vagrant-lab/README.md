# vagrant-lab — Apache com provisionamento

Réplica atualizada do lab da seção Vagrant do curso
DevOps - Mão na massa! (Glaucio Guerra).

| | Curso | Este lab |
|---|---|---|
| Box | `centos/7` | `bento/rockylinux-9` |
| Instalar Apache | `yum install -y httpd` | `dnf install -y httpd` |
| Subir serviço | `systemctl start httpd` | `systemctl enable --now httpd` |
| Página | `html/` → `/var/www/html/` | igual |
| Acesso | localhost:8080 | igual |

CentOS 7 chegou ao fim de vida em 30/06/2024: sem atualizações e
com os repositórios `yum` originais desligados. Rocky Linux 9 é da
mesma família RHEL, então os comandos da aula valem quase iguais.

## Rodar no PC pessoal

Extraia para `D:\DEV\vagrant-labs\curso-devops\vagrant-lab`:

```powershell
cd D:\DEV\vagrant-labs\curso-devops\vagrant-lab
vagrant up
```

Abra http://localhost:8080. Para usar a página da aula, substitua o
conteúdo de `html/` pelos arquivos do zip da videoaula e rode
`vagrant provision` (ou `vagrant destroy` + `vagrant up` do zero).

## Evidência de execução (15/12/2026)

Ambiente: Windows, Vagrant 2.4.9, VirtualBox 7.2.12, Hyper-V desativado.
Box `bento/rockylinux-9` versão 202510.26.0.

```text
$ curl.exe -I http://localhost:8080
HTTP/1.1 200 OK
Server: Apache/2.4.62 (Rocky Linux)
Content-Type: text/html; charset=UTF-8
```

Problema encontrado e resolvido: o plugin `vagrant-vbguest` tentou
atualizar o Guest Additions (guest 7.2.4 × host 7.2.12) e falhou por
não encontrar o `kernel-devel` exato do kernel da box, abortando antes
do provisionamento. Correção aplicada no Vagrantfile:
`config.vbguest.auto_update = false`, seguida de
`vagrant reload --provision`.

## Antes de rodar no Windows

- VirtualBox e Vagrant instalados (versões atuais).
- Hyper-V desativado, como o instrutor alerta: ele conflita com o
  VirtualBox. Guilherme confirmou em 15/12/2026 que já está
  desativado no PC pessoal dele.
