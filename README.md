# Infraestrutura como Código - Script de Provisionamento Apache

Projeto da **Formação Linux Fundamentals (DIO)** — provisionamento automatizado de servidor web Apache com aplicação estática via script Bash.

---

## 📋 Descrição

Este script implementa **Infraestrutura como Código (IaC)** para subir um servidor web Apache completo com uma aplicação web estática em uma única execução. Elimina configuração manual passo a passo.

**O que o script faz:**
1. Atualiza repositórios APT
2. Instala `apache2` + `unzip`
3. Baixa aplicação do GitHub (`denilsonbonatti/linux-site-dio`)
4. Descompacta e faz deploy para `/var/www/html/`
5. Reinicia Apache
6. Exibe status e IP de acesso

---

## 🚀 Como Usar

### Pré-requisitos
- Ubuntu/Debian (VM, EC2, VPS, bare metal)
- Acesso `root` ou `sudo`
- Conexão com internet

### Execução Rápida

```bash
# 1. Clonar este repositório
git clone https://github.com/SEU_USUARIO/seu-repo-iac-apache.git
cd seu-repo-iac-apache

# 2. Dar permissão de execução
chmod +x provisionar-apache.sh

# 3. Executar como root
sudo ./provisionar-apache.sh
```

### Testar
Abra no navegador: `http://IP_DO_SERVIDOR`
- Deve carregar o site estático da DIO (HTML/CSS/JS)

---

## 📁 Estrutura do Repositório

```
.
├── provisionar-apache.sh   # Script principal de provisionamento
└── README.md               # Este arquivo
```

---

## ⚙️ Detalhes Técnicos

| Componente | Versão/Detalhe |
|------------|----------------|
| SO Testado | Ubuntu 22.04/24.04 |
| Web Server | Apache 2.4 |
| Aplicação  | Site estático (HTML/CSS/JS) |
| Fonte App  | `github.com/denilsonbonatti/linux-site-dio` |
| Deploy Dir | `/var/www/html/` |
| Porta      | 80 (HTTP) |

### Variáveis de Ambiente (Opcional)
```bash
# Personalizar URL da aplicação
export APP_URL="https://github.com/SEU_USER/SEU_REPO/archive/refs/heads/main.zip"
export DEPLOY_DIR="/var/www/html"
```

---

## 🎯 Conceitos Demonstrados

- **IaC (Infrastructure as Code):** Infraestrutura versionável, reprodutível, automatizada
- **Idempotência:** Script pode ser executado múltiplas vezes (re-instala limpo)
- **GitOps:** Código no Git → fonte da verdade para infraestrutura
- **Automação:** Elimina erro humano em tarefas repetitivas

---

## 📚 Referência Original

- **Curso:** Formação Linux Fundamentals - DIO
- **Expert:** Denilson Bonatti
- **Repo Base:** https://github.com/denilsonbonatti/linux-projeto2-iac
- **Aplicação:** https://github.com/denilsonbonatti/linux-site-dio

---

## 📄 Licença

MIT — uso livre para fins educacionais e profissionais.

---

**Feito para o desafio de projeto da DIO** ✨