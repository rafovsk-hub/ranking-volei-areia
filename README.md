# Ranking de Vôlei de Areia

Sistema de pontuação individual de vôlei de areia: etapas agendadas com
pré-inscrição, jogos todos contra todos (duplas rotativas), ranking mensal,
prêmios e painel do organizador.

- **Front:** `index.html` único (PWA instalável), hospedado na Cloudflare
  Workers (assets estáticos, link `workers.dev`).
- **Banco/login:** Supabase (tabelas em `supabase-schema.sql`).
- **Deploy:** GitHub Actions + wrangler a cada push na `main`
  (mesmo padrão da Enzzo/Escala).

## Passos de instalação
1. Rodar `supabase-schema.sql` no SQL Editor do Supabase.
2. Rodar `migracao-pre-inscricao.sql` (permite a pré-inscrição pública
   criar o jogador pendente).
3. Authentication → Email: desligar "Confirm email"; criar o usuário do
   organizador em Authentication → Users.
4. Criar o Worker na Cloudflare e ligar o deploy automático.

Jogadores veem ranking, pontos e prêmios; WhatsApp e pagamento só aparecem
no painel do organizador (as consultas públicas não selecionam essas colunas).
