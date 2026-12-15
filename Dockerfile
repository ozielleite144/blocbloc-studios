FROM node:20-alpine
WORKDIR /app

# Instala Python 3 para extrair o ZIP da versão v33 (Império Solar Alinhado — Planetas como Continentes + Régua Solar) com 100% de precisão
RUN apk add --no-cache python3

COPY blocbloc-v33-solar-alinhado.zip /tmp/blocbloc.zip

RUN python3 -c "import zipfile, os; z=zipfile.ZipFile('/tmp/blocbloc.zip'); bs=chr(92); [ (os.makedirs(os.path.dirname(os.path.join('/app', m.filename.replace(bs,'/'))), exist_ok=True), open(os.path.join('/app', m.filename.replace(bs,'/')),'wb').write(z.read(m))) for m in z.infolist() if not m.filename.endswith('/') and not m.filename.endswith(bs) ]; print('Extracted v33 Solar Alinhado files successfully!')" && rm /tmp/blocbloc.zip

WORKDIR /app/server
RUN npm install --omit=dev

WORKDIR /app
ENV NODE_ENV=production
EXPOSE 3001
CMD ["node", "server/index.js"]
