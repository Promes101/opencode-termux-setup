# OpenCode no Termux — instalação e reinstalação

Guia passo a passo para instalar o **OpenCode** (agente de programação com IA no terminal)
nativamente no **Termux / Android ARM64**, e para restaurar tudo em um celular novo.

> Este repositório é um backup pessoal de instalação. O OpenCode em si é um projeto
> open-source; o instalador para Android é mantido em
> [C04-wq/opencode-termux](https://github.com/C04-wq/opencode-termux).

---

## Índice

1. [O que você precisa](#1-o-que-você-precisa)
2. [Instalar o Termux](#2-instalar-o-termux)
3. [Preparar o Termux](#3-preparar-o-termux)
4. [Instalar o OpenCode](#4-instalar-o-opencode)
5. [Fazer login](#5-fazer-login)
6. [Restaurar sua configuração](#6-restaurar-sua-configuração)
7. [Instalação em um comando só](#7-instalação-em-um-comando-só)
8. [Atualizar e desinstalar](#8-atualizar-e-desinstalar)
9. [Fazer backup da configuração](#9-fazer-backup-da-configuração)
10. [Solução de problemas](#10-solução-de-problemas)
11. [Segurança: o que nunca vai para o GitHub](#11-segurança-o-que-nunca-vai-para-o-github)

---

## 1. O que você precisa

| Item | Detalhe |
| --- | --- |
| Celular | Android 9 ou superior |
| Arquitetura | **ARM64 / aarch64** (praticamente todo celular moderno) |
| Espaço livre | ~1 GB (o runtime ocupa ~300 MB) |
| Internet | Para instalar, atualizar e usar os modelos de IA |
| Termux | Instalado pelo **F-Droid** ou pelo GitHub (não use a versão da Play Store) |

> ⚠️ Não funciona em Android x86, ARM 32 bits, nem em Linux de desktop.

---

## 2. Instalar o Termux

1. Baixe o Termux de uma fonte confiável:
   - **F-Droid:** https://f-droid.org/packages/com.termux/
   - **GitHub (releases):** https://github.com/termux/termux-app/releases
2. Instale o APK e abra o app.
3. **Não** instale pela Google Play: aquela versão está desatualizada e quebra o instalador.

---

## 3. Preparar o Termux

Cole os comandos abaixo, um bloco por vez:

```bash
pkg update -y && pkg upgrade -y
```

```bash
pkg install -y git curl tar coreutils ca-certificates
```

(Opcional) liberar acesso à memória interna, útil para abrir projetos:

```bash
termux-setup-storage
```

Aceite a permissão que o Android pedir.

---

## 4. Instalar o OpenCode

O instalador oficial para Termux baixa o runtime ARM64 verificado por SHA-256,
instala o Bun, o ripgrep e o libc++ automaticamente:

```bash
curl -fsSL https://raw.githubusercontent.com/C04-wq/opencode-termux/main/install.sh | bash
```

Ao terminar, confirme:

```bash
opencode --version
```

Deve aparecer algo como `2.3.0`.

> O instalador cria o comando `opencode` e o gerenciador `opencode-termux`.
> A partir daí, o próprio OpenCode avisa quando houver atualização.

---

## 5. Fazer login

1. Inicie o OpenCode:

   ```bash
   opencode
   ```

2. Faça login em um provedor de IA. Pelo terminal:

   ```bash
   opencode auth login
   ```

   Escolha **OpenCode Console** (plano gratuito/assinatura do OpenCode) ou outro
   provedor que você use (Anthropic, OpenAI, Google, OpenRouter etc.) e siga as
   instruções na tela — normalmente abre o navegador ou mostra um código.

3. Confira as contas salvas (sem mostrar segredos):

   ```bash
   opencode auth list
   ```

Pronto: dentro do OpenCode, digite sua pergunta e ele começa a trabalhar.

---

## 6. Restaurar sua configuração

Se você já usou este repositório antes, clone e rode o instalador dele:

```bash
pkg install -y git
git clone https://github.com/Promes101/opencode-termux-setup.git
cd opencode-termux-setup
bash install.sh
```

O `install.sh`:

- instala as dependências do Termux;
- instala/atualiza o OpenCode;
- copia sua configuração de `config/` para `~/.config/opencode/`
  **sem sobrescrever** arquivos que já existam.

Depois é só fazer login (passo 5).

### Onde ficam as coisas

| Caminho | Conteúdo |
| --- | --- |
| `~/.config/opencode/` | configuração (`opencode.json`, `AGENTS.md`, agentes, comandos, skills) |
| `~/.local/share/opencode/` | sessões, histórico e credenciais |
| `~/.local/share/opencode/log/` | logs |

---

## 7. Instalação em um comando só

Em um celular novo, com Termux limpo:

```bash
pkg update -y && pkg install -y git && git clone https://github.com/Promes101/opencode-termux-setup.git && bash opencode-termux-setup/install.sh
```

---

## 8. Atualizar e desinstalar

```bash
opencode-termux update     # atualiza o runtime
opencode-termux status     # mostra versão e caminhos
opencode-termux doctor     # verifica a instalação
opencode-termux uninstall  # remove runtime e comandos
```

O OpenCode também mostra um menu de atualização ao abrir, quando há versão nova.

---

## 9. Fazer backup da configuração

Depois de ajustar seu `opencode.json`, agentes ou comandos, salve no GitHub:

```bash
cd ~/opencode-termux-setup
bash backup.sh
git add -A
git commit -m "backup da configuração"
git push
```

O `backup.sh` copia **apenas arquivos seguros** de `~/.config/opencode/`
(configuração, agentes, comandos, skills, plugins e temas) para `config/`.
Credenciais, banco de sessões e senhas ficam de fora.

---

## 10. Solução de problemas

**`opencode: command not found`**
Feche e reabra o Termux (ou rode `hash -r`). Confira com `opencode-termux status`.

**Erro de arquitetura no instalador**
Só funciona em ARM64. Verifique com `uname -m` — precisa retornar `aarch64`.

**Erro de SSL / certificado**
```bash
pkg install -y ca-certificates && pkg upgrade -y
```

**Instalação trava ou cai no meio**
Atualize os pacotes (`pkg upgrade -y`), verifique a internet e rode o instalador de novo.
Ele é idempotente e pode ser repetido.

**O Android mata o Termux em segundo plano**
Desative a otimização de bateria para o Termux nas configurações do Android e,
durante tarefas longas, rode `termux-wake-lock`.

**Quero recomeçar do zero**
```bash
opencode-termux uninstall
rm -rf ~/.config/opencode ~/.local/share/opencode
```
Isso apaga configuração, sessões e credenciais. Faça backup antes se precisar.

---

## 11. Segurança: o que nunca vai para o GitHub

Este repositório é **público**. Nunca faça commit de:

- `service.json` (senha do servidor local do OpenCode);
- `auth.json` ou qualquer token/chave de API;
- `opencode.db*` (histórico de conversas e credenciais);
- pastas `log/`, `snapshot/`, `shell/`;
- arquivos `.env`.

O `.gitignore` já bloqueia esses itens, e o `backup.sh` só copia configuração segura.
Se uma chave vazar, revogue no provedor e gere outra.

---

Feito para reinstalar em minutos: **Termux → OpenCode → login → config restaurada**. 🚀
