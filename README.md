# DevOps Labs

Laboratórios práticos de DevOps do **Guilherme Tesch** — infraestrutura
como código, automação, containers, CI/CD e observabilidade, construídos
mão na massa e documentados um a um.

> Hands-on DevOps labs: infrastructure as code, automation, containers,
> CI/CD and observability. Each lab is reproducible from a clean machine
> and documented with what was built, what broke and what was learned.

## Roteiro

| # | Área | Lab | Status |
|---|---|---|---|
| 01 | Vagrant | VM Rocky Linux 9 com Apache provisionado + VM Ubuntu descartável | ✅ Concluído em 15/12/2026 |
| 02 | Git e GitHub | Fluxo de branches, PRs e este repositório | A seguir |
| 03 | Ansible | Playbooks e deploy de aplicação Java + MySQL | Planejado |
| 04 | Docker | Imagens, containers e Docker Compose | Planejado |
| 05 | Jenkins e CI/CD | Pipeline completo com Git Flow | Planejado |
| 06 | SonarQube | Qualidade e segurança de código no pipeline | Planejado |
| 07 | Kubernetes | K3s com aplicação Node.js + Redis | Planejado |
| 08 | Observabilidade | Prometheus + Grafana | Planejado |

## Como cada lab é documentado

Cada pasta de lab tem um `README.md` com:

- **Objetivo** — o que o lab constrói e por quê
- **Arquitetura** — peças envolvidas e como se conectam
- **Como executar** — comandos para reproduzir do zero
- **Evidências** — saída de comandos e capturas do resultado
- **O que aprendi** — conceitos e armadilhas encontradas
- **Próximos passos** — evoluções naturais do lab

## Práticas aplicadas neste repositório

- Infraestrutura descrita em código (Vagrantfile, playbooks, Dockerfiles)
- Ambientes reproduzíveis e descartáveis
- Commits convencionais e histórico limpo
- Validação automática dos scripts via GitHub Actions
- Nenhum segredo, box ou imagem de VM versionado

## Sobre

Profissional de TI em transição para Cloud/DevOps, 2x AWS Certified
(Cloud Practitioner e AI Practitioner).

- LinkedIn: https://www.linkedin.com/in/guilherme-tesch-ba0766241/
- Credly: https://www.credly.com/users/guilherme-tesch.cf8909b5
