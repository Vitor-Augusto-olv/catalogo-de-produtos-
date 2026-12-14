# AVR Pack Embalagens: como colocar no ar

1. Crie um projeto em supabase.com.
2. Em **SQL Editor**, cole o conteúdo de `banco.sql` e execute.
3. Em **Authentication > Users**, crie seu usuário (e-mail e senha) e copie o ID dele.
4. No SQL Editor: `insert into admins values ('ID-COPIADO');`
5. Em **Authentication**, desative o cadastro de novos usuários (sign ups).
6. Em `config.js`, cole a URL do projeto e a chave anon (nunca a service_role).
7. Publique a pasta na Netlify, Vercel ou Cloudflare Pages.

A vitrine é o `index.html`; o painel é o `admin.html`.
