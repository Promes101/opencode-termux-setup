# config/

Esta pasta guarda a **configuração segura** do OpenCode para ser restaurada em
outro celular. O `install.sh` copia o conteúdo daqui para `~/.config/opencode/`
sem sobrescrever arquivos que já existam.

## O que pode ficar aqui

- `opencode.json` — configuração principal (modelo padrão, provedores, permissões)
- `cli.json` — preferências do terminal (tema, modo claro/escuro)
- `AGENTS.md` — instruções globais para o agente
- `agents/` — subagentes personalizados
- `commands/` — comandos personalizados
- `skills/` — skills
- `plugins/` — plugins
- `themes/`, `tui.json` — aparência e interface

## O que NUNCA pode ficar aqui

- `service.json` (senha do servidor local)
- `auth.json` ou chaves/tokens de API
- `*.db` (sessões e credenciais)
- logs, snapshots e caches

Esses itens são bloqueados pelo `.gitignore`. Para preencher esta pasta, rode
`bash backup.sh` na raiz do repositório.

## Exemplo de `opencode.json`

```json
{
  "model": "opencode/deepseek-v4.1-flash-free"
}
```

O campo `model` usa o formato `provedor/modelo`. Veja as opções disponíveis com
`opencode models`. Este arquivo é opcional: sem ele, o OpenCode usa o padrão.

## Exemplo de `cli.json`

```json
{
  "theme": {
    "name": "tokyonight",
    "mode": "dark"
  }
}
```

Temas disponíveis incluem `tokyonight`, `catppuccin`, `gruvbox`, `dracula`,
`nord`, `everforest`, `kanagawa`, `rosepine`, `opencode` e `system`.
Use `"mode": "system"` para seguir o tema do terminal.
