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
- Caderno inteligente ligado à API Google Gemini 3.5 Flash Lite para resumos e quizzes de 10 perguntas.
- Ferramentas de correcção de português, formatação académica e criação de planos de slides com Gemini.
- Chave API configurável no Perfil e guardada no localStorage do navegador.
- Editor de trabalhos e atalhos para ferramentas académicas.
- Passe Semestral VIP (4.500 Kz / 5 meses) com apresentação dos benefícios.
- Interface responsiva e metadados PWA para iPhone/Safari.

## Estado das integrações
Esta é a primeira versão funcional da interface. Os dados ainda são de demonstração e ficam no estado da sessão do navegador. Ainda não estão ligados:
- Supabase Auth, PostgreSQL e Storage.
- A API Gemini é chamada directamente pelo navegador. Cada utilizador deve inserir a sua própria chave em Perfil; para builds controlados também é aceite VITE_GEMINI_API_KEY.
- Leitura e processamento de ficheiros PDF.
- Pagamentos AppyPay, Kamba ou Multicaixa Express.
- Sincronização de dados entre dispositivos e limites reais do plano gratuito.

A chave Gemini inserida no Perfil fica no localStorage do navegador e é enviada directamente à API Google; usa uma chave pessoal, restringe-a no Google AI Studio quando possível e não a partilhes. Para uma aplicação multiutilizador em produção, prefere um backend com gestão segura de chaves.

## Publicação
O projecto usa Vite e pode ser publicado em GitHub Pages, Netlify ou Vercel. Para produção, configurar HTTPS para permitir a instalação PWA.