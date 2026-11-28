# BloxBlox — Plataforma de Jogos 3D, Studio e Multiplayer

**BloxBlox** é uma plataforma web completa inspirada no Roblox, construída com **React + TypeScript + Three.js + Tailwind CSS** no frontend e **Node.js + Express + Socket.io** no backend.

## O que está incluído

1. **Portal de Jogos Estilo Roblox (Descobrir)**
   - Catálogo de experiências 3D com busca ao vivo, filtros por categoria, sistema de curtidas/descurtidas, favoritos, comentários, ranking de recordes (Leaderboard) e contador de jogadores online em tempo real.
2. **Contas, Perfis, Avatares 3D, Loja e BloxCoins**
   - Entrada imediata como convidado ou criação de conta permanente com senha.
   - Editor de Avatar 3D interativo em 360° (cores de cabeça, tronco, braços e pernas + poses animadas).
   - Loja de itens 3D com **Provador 3D ao vivo** (chapéus, coroas, asas de dragão, jetpacks, espadas, visores e auras animadas) compráveis com **BloxCoins** ganhos jogando ou publicando mundos.
3. **4 Jogos 3D Jogáveis no Navegador (Engine Three.js)**
   - **Mega Obby do Céu** — Parkour em ilhas flutuantes com checkpoints, plataformas móveis, lava e trampolins.
   - **Caça às Moedas: Ilha Neon** — Arena cyberpunk de coleta em 60 segundos com torres e propulsores turbo.
   - **Torre da Lava** — Escalada vertical em espiral fugindo da lava que sobe sem parar.
   - **Labirinto Cyber 3D** — Corredores holográficos no espaço com lasers e atalhos.
4. **BloxStudio 3D (Editor de Mundos & Publicação)**
   - Construa seus próprios mundos em grade 3D com blocos sólidos, móveis, lava, trampolins, turbos, moedas, checkpoints, spawns e troféu final.
   - Botão **Testar Agora** para jogar instantaneamente e **Publicar** para enviar ao catálogo global (+100 BloxCoins de bônus!).
5. **Multiplayer em Tempo Real + Chat Online (Socket.io)**
   - Veja outros jogadores na mesma sala 3D com seus avatares customizados e nametags em tempo real.
   - Chat dentro das salas de jogo + Chat Global ao vivo e lista de jogadores online com botão "Entrar na Sala".

## Como Executar

```bash
# 1. Instalar dependências (se ainda não instalou)
npm run install:all

# 2. Compilar o frontend
npm run build

# 3. Iniciar o servidor (http://localhost:3000)
npm start
```

Depois abra `http://localhost:3000` no navegador (abra em duas abas para testar o multiplayer ao vivo!).
