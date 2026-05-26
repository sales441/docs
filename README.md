# Vikingo Ads Brain — Docs

Scripts SQL e documentação do banco de dados (Supabase) usado pelo sistema **Vikingo Ads Brain**.

## Conteúdo

| Arquivo                | Descrição                                              |
| ---------------------- | ------------------------------------------------------ |
| `supabase_schema.sql`  | DDL das tabelas do banco (usuários, marcas, produtos, métricas de Ads, regras, alertas etc.) |
| `supabase_seed.sql`    | Dados iniciais para popular o banco                    |

## Como acessar o banco

O banco de dados é hospedado no **Supabase**. Para acessar o painel:

1. Entre em https://supabase.com/dashboard com a conta que gerencia o projeto.
2. Selecione o projeto do Vikingo Ads Brain.
3. As credenciais de conexão (URL, `anon key`, `service_role key`) ficam em **Project Settings → API**.
4. O editor SQL fica no menu lateral em **SQL Editor**.

## Como provisionar o banco do zero

Pré-requisitos: um projeto Supabase criado.

1. Abra o **SQL Editor** no painel do Supabase.
2. Cole e execute o conteúdo de `supabase_schema.sql` para criar as tabelas.
3. (Opcional) Execute `supabase_seed.sql` para popular com dados de exemplo.

Alternativa via CLI do Supabase:

```bash
# instalar CLI (uma vez)
npm i -g supabase

# autenticar e linkar o projeto
supabase login
supabase link --project-ref <PROJECT_REF>

# aplicar schema e seed
supabase db execute --file supabase_schema.sql
supabase db execute --file supabase_seed.sql
```

## Integração com o frontend

O frontend ([`sales441/vikingo-ads-brain-frontend-deploy`](https://github.com/sales441/vikingo-ads-brain-frontend-deploy)) consome a API que opera sobre este banco. Consulte o README daquele repositório para instruções de execução local e acesso ao ambiente de produção.
