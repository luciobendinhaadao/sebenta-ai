# Sebenta.ai — O teu copiloto universitário

Aplicação académica mobile-first, preparada para instalação como PWA.

## Executar localmente
Instala as dependências com npm install e inicia com npm run dev.

## Build de produção
Executa npm run build. A pasta de publicação é dist.

## O que já está implementado
- Dashboard com resumo académico e próximas avaliações.
- Gestão de cadeiras com média, assiduidade e datas de avaliação.
- Adição de cadeiras durante a sessão.
- Caderno inteligente com ferramentas demonstrativas de resumo e quiz.
- Editor de trabalhos e atalhos para ferramentas académicas.
- Passe Semestral VIP (4.500 Kz / 5 meses) com apresentação dos benefícios.
- Interface responsiva e metadados PWA para iPhone/Safari.

## Estado das integrações
Esta é a primeira versão funcional da interface. Os dados ainda são de demonstração e ficam no estado da sessão do navegador. Ainda não estão ligados:
- Supabase Auth, PostgreSQL e Storage.
- API Gemini/OpenAI para geração real de conteúdos.
- Leitura e processamento de ficheiros PDF.
- Pagamentos AppyPay, Kamba ou Multicaixa Express.
- Sincronização de dados entre dispositivos e limites reais do plano gratuito.

Nunca coloques chaves privadas no frontend. Integrações pagas devem passar por funções seguras no backend.

## Publicação
O projecto usa Vite e pode ser publicado em GitHub Pages, Netlify ou Vercel. Para produção, configurar HTTPS para permitir a instalação PWA.