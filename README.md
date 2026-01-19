# Docker Swarm com Vagrant

Este repositório provisiona automaticamente um **cluster Docker Swarm** utilizando **Vagrant** e **VirtualBox**, criando uma máquina **master** e três **workers**, todas baseadas no **Ubuntu 22.04**.

O projeto é ideal para **ambientes de estudo, testes locais e laboratórios de orquestração com Docker Swarm**.

---

## 📐 Arquitetura do Cluster

O cluster é composto por **4 máquinas virtuais**:

| Nome    | Função  | IP              | CPU | Memória |
|--------|--------|-----------------|-----|---------|
| master | Manager | 192.168.1.50    | 1   | 1024 MB |
| node01 | Worker  | 192.168.1.51    | 1   | 1024 MB |
| node02 | Worker  | 192.168.1.52    | 1   | 1024 MB |
| node03 | Worker  | 192.168.1.53    | 1   | 1024 MB |

Todas as máquinas utilizam a box:


---

## ⚙️ Tecnologias Utilizadas

- Vagrant
- VirtualBox
- Docker
- Docker Swarm
- Shell Script

---

## 📁 Estrutura do Repositório

.
├── Vagrantfile
├── instalar-docker.sh
├── master.sh
├── worker.sh
└── README.md


### Descrição dos arquivos

- **Vagrantfile**  
  Define dinamicamente as máquinas virtuais, recursos de hardware, rede e provisionamento.

- **instalar-docker.sh**  
  Script responsável por instalar o Docker em todas as máquinas do cluster.

- **master.sh**  
  Inicializa o Docker Swarm no nó master e gera o token de entrada dos workers.

- **worker.sh**  
  Adiciona automaticamente os nós workers ao Swarm utilizando o token fornecido pelo master.

---

## 🚀 Como Executar o Projeto

### Pré-requisitos

Antes de iniciar, instale:

- [VirtualBox](https://www.virtualbox.org/)
- [Vagrant](https://www.vagrantup.com/)

### Subindo o cluster

No diretório do projeto, execute:

```bash 
vagrant up
```


🔍 Verificando o Cluster

Acesse o nó master:

vagrant ssh master