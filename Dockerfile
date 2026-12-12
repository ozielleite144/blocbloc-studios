FROM node:20-alpine
RUN apk add --no-cache python3
WORKDIR /app

COPY blocbloc-v24-dinoterra-multiplayer.zip /tmp/app.zip
RUN python3 -c "import zipfile, os; z=zipfile.ZipFile('/tmp/app.zip'); bs=chr(92); [ (os.makedirs(os.path.dirname('/app/'+m.filename.replace(bs,'/')), exist_ok=True), open('/app/'+m.filename.replace(bs,'/'), 'wb').write(z.read(m))) for m in z.infolist() if not m.is_dir() ]; z.close()" && rm /tmp/app.zip

ENV NODE_ENV=production
ENV PORT=3000

RUN npm install --prefix server --omit=dev --no-audit --no-fund

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/api/health || exit 1

CMD ["node", "server/index.js"]
