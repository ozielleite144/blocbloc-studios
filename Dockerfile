FROM node:20-alpine
WORKDIR /app

COPY blocbloc-github-deploy.zip ./
RUN apk add --no-cache python3 \
  && python3 -c "import zipfile, pathlib; z = zipfile.ZipFile('blocbloc-github-deploy.zip'); [(lambda p: (p.parent.mkdir(parents=True, exist_ok=True), p.write_bytes(z.read(i))))(pathlib.Path(i.filename.replace(chr(92), '/'))) for i in z.infolist() if not i.is_dir() and not i.filename.endswith(('/', chr(92)))]" \
  && rm blocbloc-github-deploy.zip \
  && mkdir -p server/data

RUN npm install --prefix client --no-audit --no-fund && npm run build --prefix client
RUN npm install --prefix server --omit=dev --no-audit --no-fund

ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000

CMD ["node", "server/index.js"]
