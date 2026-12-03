# scorpion-nuvem

Repositório de arranque do Scorpion na nuvem. Este repositório **não contém código do Scorpion**; apenas o contentor de arranque que descarrega o snapshot atual do R2 e inicia o serviço.

## O que faz

No arranque, o contentor:

1. Instala dependências de sistema (`rclone`, `zstd`) pela imagem Docker.
2. Descarrega `codigo/atual.tar.zst` do bucket R2 (com fallback para `codigo/anterior.tar.zst`).
3. Descomprime o código para `/app/Scorpion`.
4. Restaura `dados/` e `dados/memoria/` do R2.
5. Instala `requirements-nuvem.txt` do snapshot.
6. Executa `python -m nuvem.servico`.

## Variáveis de ambiente necessárias

| Variável | Descrição |
| --- | --- |
| `R2_ENDPOINT` | Endpoint S3 compatível do Cloudflare R2. |
| `R2_ACCESS_KEY_ID` | Access key ID do R2. |
| `R2_SECRET_ACCESS_KEY` | Secret access key do R2. |
| `R2_BUCKET` | Nome do bucket R2 onde estão os snapshots e dados. |

Todas são obrigatórias; o `start.sh` falha cedo se alguma faltar.

## Deploy

O deploy é feito pelo **Render** a partir deste repositório. O Render constrói a imagem usando o `Dockerfile` e executa o `start.sh` como comando do contentor. As variáveis acima devem ser configuradas como variáveis de ambiente no serviço do Render.
