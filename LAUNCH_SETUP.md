# Sebenta.ai — configuração da versão de lançamento

## Chave Gemini (servidor)
A chave Gemini não é enviada para o navegador. Configura-a como secret da Supabase Edge Function:

- Nome: `GEMINI_API_KEY`
- Valor: chave da Google AI Studio / Gemini API

No painel Supabase: Project Settings → Edge Functions → Secrets (ou Edge Functions → Secrets, conforme a versão do painel). Depois de guardar, a função `sebenta-ai` passa a conseguir gerar resumos, perguntas e resolver fotografias.

A função está publicada com verificação JWT activa e usa o utilizador autenticado. Cada pedido de IA chama `consume_ai_generation()` no banco para aplicar os 3 usos grátis mensais ou o VIP.

## Funcionalidades
- PDF.js no navegador: extrai texto até 30 páginas e 25.000 caracteres; não envia o PDF inteiro ao servidor.
- Explicador por foto: aceita imagens até 6 MB e envia a imagem à Edge Function.
- Página de apresentação: aparece antes do login e inclui instruções de instalação no iPhone.
- Painel Admin: só aparece no Perfil para `quiryrich@gmail.com`; a autorização é repetida na Edge Function e na função SQL.

## Activação VIP
A função SQL `public.admin_activate_vip(text)` foi criada no projecto Supabase. A migração correspondente está em `supabase/migrations/20261207183000_admin_activate_vip.sql`.


Última revisão: interface de lançamento e gestão VIP integradas na branch `main`.
