-- Permite a pre-inscricao publica criar o jogador (fica pendente ate o organizador confirmar)
create policy "cadastro publico jogador" on public.jogadores
  for insert with check (true);
