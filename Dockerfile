FROM node:20-alpine
RUN apk add --no-cache python3
WORKDIR /app

COPY blocbloc-v15-moba-evolucao.zip /tmp/blocbloc.zip
RUN python3 -c "import zipfile, pathlib; z=zipfile.ZipFile('/tmp/blocbloc.zip'); bs=chr(92); [ (p := pathlib.Path('/app') / n.replace(bs, '/'), p.mkdir(parents=True, exist_ok=True) if n.endswith(('/', bs)) else (p.parent.mkdir(parents=True, exist_ok=True), p.write_bytes(z.read(n)))) for n in z.namelist() ]" \
  && rm /tmp/blocbloc.zip

WORKDIR /app/client
RUN npm install --no-audit --no-fund && npm run build

WORKDIR /app/server
RUN npm install --omit=dev --no-audit --no-fund

ENV NODE_ENV=production
EXPOSE 10000
CMD ["node", "index.js"]
