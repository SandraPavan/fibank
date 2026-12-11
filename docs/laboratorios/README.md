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

Um por vez, na raiz do clone, com o Docker Desktop aberto. Não é preciso
instalar Node.js nem rodar `npm ci`:

```bash
docker compose up --build --wait
docker compose ps -a
docker compose logs --tail 50 api web
curl --fail http://localhost:8080/api/health
```

O esperado é `mongo`, `api` e `web` como `healthy`, `mongo-init` como
`Exited (0)` e a resposta `{"status":"ok"}`. A interface fica em
`http://localhost:8080/`.

Ao terminar, use `docker compose down`, que preserva os dados. Não use
`docker compose down --volumes`: ele apaga os dados locais.

## Encontro 2

| Lab                     | Modelo                                                   | Onde usar                                              |
| ----------------------- | -------------------------------------------------------- | ------------------------------------------------------ |
| 4. Validação local      | [entrega-didatica.md](modelos/entrega-didatica.md)       | `docs/workshop/SEU-USUARIO/entrega-didatica.md`        |
| 4. Validação local      | [validar-entrega.sh](modelos/validar-entrega.sh)         | `scripts/workshop/SEU-USUARIO/validar-entrega.sh`      |
| 5. GitHub Actions       | [validacao-didatica.yml](modelos/validacao-didatica.yml) | `.github/workflows/validacao-didatica-SEU-USUARIO.yml` |
| 5. GitHub Actions       | [descricao-pr-lab5.md](modelos/descricao-pr-lab5.md)     | Descrição do PR, no GitHub                             |
| 6. Falha e correção     | Nenhum                                                   | Editar o documento do Lab 4                            |
| 7. Evidências e decisão | [decisao-lab7.md](modelos/decisao-lab7.md)               | Comentário no PR do Lab 5                              |

### Lab 4 — Copiar o documento e o script

Já na sua branch `ci/actions-didatico-SEU-USUARIO`:

```bash
mkdir -p docs/workshop/SEU-USUARIO scripts/workshop/SEU-USUARIO
cp docs/laboratorios/modelos/entrega-didatica.md docs/workshop/SEU-USUARIO/
cp docs/laboratorios/modelos/validar-entrega.sh scripts/workshop/SEU-USUARIO/
```

Abra o script copiado, troque `SEU-USUARIO` na linha `arquivo=` e salve. Depois:

```bash
bash scripts/workshop/SEU-USUARIO/validar-entrega.sh
echo $?
```

O resultado esperado é a mensagem `OK` e o código `0`.

### Lab 5 — Copiar o workflow

```bash
cp docs/laboratorios/modelos/validacao-didatica.yml .github/workflows/validacao-didatica-SEU-USUARIO.yml
```

No arquivo copiado, troque `SEU-USUARIO` nos **três** lugares: `name` do
workflow, `name` do job e `run`. No PR deve aparecer só o check
`Validar documento SEU-USUARIO`.

### Lab 6 — Provocar e corrigir a falha

Só no **seu** documento, troque `## Recuperação` por `## Retomada`, execute o
script e envie o commit. Depois restaure o título e envie outro commit.

### Lab 7 — Registrar a decisão

Copie o [modelo](modelos/decisao-lab7.md) para um comentário no PR e substitua
tudo que está entre colchetes pelo que você realmente observou.
