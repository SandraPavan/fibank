# Laboratórios — Do Código à Entrega

Modelos para copiar durante os laboratórios do workshop. O passo a passo está
no guia dos sete laboratórios; aqui ficam só os arquivos e os comandos de apoio.

## Antes de começar

- Troque `SEU-USUARIO` pelo seu username do GitHub, **em letras minúsculas**,
  nos comandos, nos nomes e no conteúdo dos arquivos.
- Execute os comandos no **Git Bash**, na **raiz do clone** do FinBank.
- Copie os modelos para os caminhos indicados. Não edite os originais.

## Encontro 1

| Lab                      | Modelo                                               | Onde usar                              |
| ------------------------ | ---------------------------------------------------- | -------------------------------------- |
| 1. Alteração rastreável  | [checklist-qa.md](modelos/checklist-qa.md)           | `checklist-qa-SEU-USUARIO.md`, na raiz |
| 2. PR e revisão          | [descricao-pr-lab2.md](modelos/descricao-pr-lab2.md) | Descrição do PR, no GitHub             |
| 3. FinBank em containers | Nenhum                                               | [Comandos do Lab 3](#lab-3--comandos)  |

### Lab 1 — Copiar o checklist

Já na sua branch `docs/checklist-qa-SEU-USUARIO`:

```bash
cp docs/laboratorios/modelos/checklist-qa.md checklist-qa-SEU-USUARIO.md
```

### Lab 2 — Descrição do PR

Abra o [modelo](modelos/descricao-pr-lab2.md), copie o texto para a descrição
do PR e troque `SEU-USUARIO`. Este PR não executa checks automáticos: a
revisão é feita pela sua dupla.

### Lab 3 — Comandos

Um por vez, com o Docker Desktop aberto:

```bash
npm run workshop:start
npm run workshop:status
docker compose -p finbank -f compose.yaml ps -a
docker compose -p finbank -f compose.yaml logs --tail 50 api web
curl --fail http://localhost:8080/api/health
```

A interface fica em `http://localhost:8080/`. Ao terminar, use
`npm run workshop:stop`, que preserva os dados. Não use `workshop:reset`: ele
apaga os dados locais.
