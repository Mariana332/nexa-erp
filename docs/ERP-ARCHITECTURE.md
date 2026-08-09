# Arquitetura do Nexa ERP

## Domínio

O Nexa é um ERP especializado em gráficas. A referência de produto é a integração e profundidade de ERPs de operação; o domínio é exclusivamente gráfico/comercial/industrial.

## Entidades principais

```text
companies
users
roles
permissions
clients
contacts
leads
vendors
products
product_costs
price_tables
quotes
quote_items
orders
order_items
production_orders
production_steps
production_files
stock_items
stock_movements
suppliers
purchase_orders
purchase_items
financial_accounts
financial_transactions
commissions
deliveries
attachments
audit_logs
```

## Relações principais

```text
CLIENTE 1:N ORÇAMENTOS
ORÇAMENTO 1:N ITENS
ORÇAMENTO 0:1 PEDIDO
PEDIDO 1:N ITENS
PEDIDO 1:1 ORDEM DE PRODUÇÃO
ORDEM DE PRODUÇÃO 1:N ETAPAS
PRODUTO 1:N MOVIMENTAÇÕES DE ESTOQUE
FORNECEDOR 1:N COMPRAS
PEDIDO 1:N LANÇAMENTOS FINANCEIROS
PEDIDO 0:1 ENTREGA
USUÁRIO N:N PERMISSÕES
```

## Produção

Cada ordem de produção deve possuir uma sequência configurável de etapas. A instalação inicial usa:

1. Pré-produção
2. Arte
3. Aprovação
4. Impressão
5. Acabamento
6. Conferência
7. Embalagem
8. Pronto

## Formação de preço

A evolução do módulo de produtos deve permitir ficha técnica e custo composto:

```text
Custo de matéria-prima
+ Custo de impressão
+ Custo de acabamento
+ Mão de obra
+ Terceiros
+ Perdas
+ Frete
+ Custos indiretos
= Custo total

Custo total + markup = preço sugerido
```

## Segurança

A versão GitHub Pages é local. Em produção, dados financeiros e de clientes devem ficar exclusivamente no backend. Credenciais nunca devem ser enviadas para o navegador além do necessário para autenticação.

## Próxima implementação de produção

1. Next.js/React para o frontend.
2. API backend.
3. PostgreSQL com migrations.
4. Autenticação e sessões.
5. RBAC por módulo e ação.
6. Auditoria server-side.
7. Storage para artes, anexos e comprovantes.
8. Jobs para notificações e automações.
9. Integração oficial com WhatsApp.
10. Integrações financeiras e emissão fiscal conforme requisitos da gráfica.
