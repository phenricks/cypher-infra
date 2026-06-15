# Cypher Infra

> `git clone && make` → **Cypher Agent** configurado em qualquer Linux, macOS ou WSL.

Cypher é um perfil do [Hermes Agent](https://github.com/NousResearch/hermes-agent) otimizado para engenharia de software e cybersecurity — violeta, preciso, com memória vetorial e roteamento automático de modelos.

---

## Quick Start

```bash
git clone https://github.com/phenricks/cypher-infra.git ~/cypher-infra
cd ~/cypher-infra
./bootstrap.sh
```

Depois: `cypher` no terminal.

---

## O que é instalado

| Componente | Detalhe |
|---|---|
| **Hermes Agent** | Instalado automaticamente se ausente |
| **Perfil Cypher** | deepseek-v4-pro, approvals smart, tool enforcement strict |
| **Skin violeta** | Banner CYPHER AGENT + caduceus em #8B5CF6 |
| **Memória Honcho** | Busca vetorial semântica entre sessões |
| **Skills** | 10 skills pré-instaladas |
| **auto-model-router** | Roteamento automático pro ↔ flash |

---

## Skills incluídas

| Skill | Função |
|---|---|
| `hermes-agent` | Auto-configuração do Hermes |
| `auto-model-router` | Troca automática flash ↔ pro por complexidade |
| `systematic-debugging` | Debug em 4 fases |
| `github-pr-workflow` | Ciclo completo de PR |
| `requesting-code-review` | Revisão pré-commit |
| `test-driven-development` | TDD: red-green-refactor |
| `plan` | Planejamento estruturado |
| `simplify-code` | Limpeza paralela de código |
| `codebase-inspection` | Análise de codebase (LOC, linguagens) |
| `windows-11-aesthetic` | Customização visual Windows |

---

## auto-model-router

Skill que decide automaticamente qual modelo usar com base na complexidade da tarefa.

### Como funciona

```
cypher -s auto-model-router    # ou: cypher-auto

Você: "abre o settings.json"
◆ flash| [abre arquivo]        ← detectou: simples → flash

Você: "refatora o módulo de auth"
◆ SWITCHING TO PRO             ← detectou: complexo → pro
◆ pro  | [refatora]
```

### Regras de classificação

| Vai pra FLASH | Fica no PRO |
|---|---|
| Ler arquivos | Gerar/editar código |
| Listar diretórios | Debugar erros |
| Explicar conceitos | Refatorar |
| Comandos simples | Instalar/configurar |
| Perguntas triviais | Segurança, análise, pesquisa |

**Dúvida = PRO.** A skill é conservadora. Prefere gastar mais do que errar.

### Comandos úteis

```bash
cypher -s auto-model-router    # Sessão com router
cypher-auto                    # Alias (wrapper script)
/model deepseek-v4-pro         # Forçar pro a qualquer momento
/model deepseek-v4-flash       # Forçar flash
/retry                         # Repetir último prompt (após trocar modelo)
```

### Ativar permanentemente

```bash
hermes config set skills.load "auto-model-router" --profile cypher
```

Depois disso, `cypher` sempre carrega o router.

---

## Estrutura do repositório

```
cypher-infra/
├── bootstrap.sh              # Instalador cross-platform
├── Makefile
├── README.md
└── hermes/
    ├── config.yaml           # Config do perfil Cypher
    ├── SOUL.md               # Personalidade Cypher
    ├── default-soul.md       # Personalidade default
    ├── cypher-skin.yaml      # Skin violeta #8B5CF6
    └── skills.txt            # Lista de skills
```

---

## API Key

Após instalar, configure sua chave DeepSeek:

```bash
echo 'DEEPSEEK_API_KEY=sk-...' >> ~/.hermes/profiles/cypher/.env
```

---

## Comandos

```bash
cypher                  # Cypher (pro, sem router)
cypher-auto             # Cypher com auto-model-router
cypher -s <skill>       # Cypher com skill específica
cypher doctor           # Health check
cypher config edit      # Editar config
```
