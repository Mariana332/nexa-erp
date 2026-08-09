# Arquitetura

## MVP atual
Aplicação estática com `index.html` e persistência em `localStorage`.

## Evolução recomendada

```text
Next.js / React
      ↓
API + autenticação
      ↓
PostgreSQL
      ↓
Storage de arquivos
      ↓
WhatsApp oficial / e-mail / fiscal
```

## Entidades futuras

users, roles, permissions, companies, clients, vendors, products, price_tables, quotes, quote_items, orders, order_items, production_orders, production_steps, stock_items, stock_movements, suppliers, purchase_orders, financial_transactions, commissions, attachments e audit_logs.

## Regra
Credenciais e tokens nunca devem ser publicados no front-end.
