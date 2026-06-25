# Servidor Gotenberg (Office → PDF) para o Sintase PDF

O site (Netlify estático) não consegue converter **Word/Excel/PPT → PDF** sozinho —
isso exige o **Gotenberg** (motor LibreOffice) acessível pela internet. Suba este
container e me envie a **URL HTTPS**; eu ligo o proxy `/gotenberg` no Netlify.

> Gera PDF com **texto selecionável** e alta fidelidade. Todo o resto do app é client-side.

## Opção A — Render (free, mais fácil)

1. Crie um **repositório novo** no GitHub com o conteúdo desta pasta (o `Dockerfile`
   precisa ficar na raiz desse repo).
2. No [Render](https://render.com): **New → Web Service** → conecte o repo.
   - Runtime: **Docker** · Plano: **Free** · Health Check Path: **/health**
   - (Ou use **New → Blueprint** que o Render lê o `render.yaml` automaticamente.)
3. Após o deploy, copie a URL: algo como `https://sintase-gotenberg.onrender.com`.
4. Teste: abra `https://SUA-URL/version` — deve responder com a versão do Gotenberg.

> O free tier "dorme" após ~15 min sem uso; a 1ª conversão depois disso pode levar
> ~30–60s acordando. Para evitar, use um plano pago (Render/Fly/Railway).

## Opção B — Fly.io

```bash
fly launch --dockerfile ./Dockerfile --no-deploy   # defina internal_port = 3000 no fly.toml
fly deploy
```

## Opção C — Render sem repo (imagem direta)

**New → Web Service → Deploy an existing image** → `docker.io/gotenberg/gotenberg:8`
e em **Docker Command** cole:
`gotenberg --chromium-disable-routes=true --api-port=3000 --api-timeout=120s`

## Depois

Me mande a URL HTTPS final. Eu adiciono ao `netlify.toml` do app:

```toml
[[redirects]]
  from = "/gotenberg/*"
  to = "https://SUA-URL-DO-GOTENBERG/:splat"
  status = 200
  force = true
```

e republico (quando você autorizar).
