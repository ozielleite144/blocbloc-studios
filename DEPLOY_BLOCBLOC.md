# Guia Oficial de Publicação na Nuvem — BlocBloc Studios (HTTPS + Domínio + PostgreSQL)

Este guia coloca o **BlocBloc Studios** online 24h por dia com **HTTPS gratuito**, **WebSockets (multiplayer)**, **PostgreSQL na nuvem** e **Pix/Cartão via Mercado Pago** em menos de 10 minutos.

---

## Opção A — Deploy 1-Clique no **Render.com** (com PostgreSQL incluso!)
1. Crie uma conta gratuita no **GitHub** e suba esta pasta do projeto para um repositório privado.
2. Crie conta em [render.com](https://render.com) → clique em **New → Blueprint** e conecte seu repositório.
3. O Render lê automaticamente o arquivo **`render.yaml`** já incluso no projeto, cria:
   - O banco **PostgreSQL (`blocbloc-db`)** e injeta `DATABASE_URL` sozinho.
   - O **Web Service (`blocbloc-studios`)** com Docker, HTTPS automático e `NODE_ENV=production`!
4. Assim que o deploy terminar, copie a URL gerada (ex: `https://blocbloc-studios.onrender.com`) e teste:
   - `https://sua-url/api/health` → deve responder `"ok": true, "storage": "postgresql"`.

---

## Opção B — Deploy no **Railway.app** (Recomendado para baixa latência + Multiplayer)
1. Suba o projeto para um repositório privado no **GitHub**.
2. Acesse [railway.app](https://railway.app) → **New Project → Deploy from GitHub Repo** (usa automaticamente o `railway.json` + `Dockerfile`).
3. No mesmo projeto Railway, clique em **+ New → Database → Add PostgreSQL**.
4. No serviço do BlocBloc, abra **Variables** e adicione:
   - `DATABASE_URL` = `${{Postgres.DATABASE_URL}}`
   - `NODE_ENV` = `production`
   - `SESSION_SECRET` = *(qualquer texto aleatório longo de 40+ caracteres)*
   - `PUBLIC_BASE_URL` = `https://seu-dominio.com.br`
5. *(Opcional)* Se preferir banco externo gratuito de alta capacidade, use **Neon.tech** ou **Supabase** e cole a Connection String em `DATABASE_URL`.

---

## Passo Final — Conectar seu Domínio Próprio (`.com.br`) com HTTPS Gratuito
1. Registre `blocbloc.com.br` no [registro.br](https://registro.br) (~R\$ 40/ano).
2. No painel do **Render** ou **Railway**, vá em **Settings → Custom Domains** e digite `blocbloc.com.br` e `www.blocbloc.com.br`.
3. Copie os registros DNS (`CNAME` / `A`) informados e cole no Registro.br (ou Cloudflare DNS gratuito).
4. Em poucos minutos o certificado **SSL/HTTPS** fica verde automaticamente!

---

## Checklist Final Antes de Divulgar e Cobrar (100% Pronto!)
1. Acesse seu site publicado e entre como **Fundador** (usuário: `Fundador`, senha inicial `fundador123`).
2. Vá em **Painel Fundador → Segurança de Produção**:
   - Troque a senha padrão para uma **senha forte** (≥ 8 caracteres).
   - Confirme que o **Modo Blindado (Produção)** está **ON**.
3. Vá em **Painel Fundador → Dados Empresariais, CNPJ & Compliance**:
   - Atualize sua **Razão Social**, **CNPJ** e e-mails oficiais.
   - Copie os links públicos `/termos`, `/privacidade` e `/reembolso`.
4. Vá em **Painel Fundador → Checkout Real — Mercado Pago**:
   - Cole seu **Access Token (`APP_USR-...`)** de Produção e clique em **Testar Conexão**.
   - Cadastre no Painel de Desenvolvedores do Mercado Pago a URL do Webhook:
     `https://seu-dominio.com.br/api/webhooks/mercadopago` (evento: **Pagamentos**).
   - Mude o modo para **Produção Real (Mercado Pago Pix + Cartão)** e salve!
5. Faça 1 compra teste de R\$ 4,90 via Pix para confirmar a liberação automática na sua conta!
