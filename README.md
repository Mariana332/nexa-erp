# Nexa ERP

ERP front-end para gestão de gráficas, publicado para GitHub Pages.

## Módulos

- Dashboard
- CRM e clientes
- Vendedores e comissão
- Produtos e serviços
- Orçamentos
- Conversão de orçamento em pedido
- Vendas e pedidos
- Produção
- Estoque e insumos
- Fornecedores
- Financeiro / contas a receber e pagar
- Configurações
- Backup e restauração JSON

## Publicação

O projeto é estático e pode ser publicado pelo GitHub Pages em **Settings → Pages → Deploy from a branch → main → root**.

## Estado atual

A aplicação usa `localStorage` para persistência local. Isso é adequado para MVP, demonstração e uso individual. Para operação real com vários vendedores, o próximo passo é substituir a camada local por API + PostgreSQL + autenticação + permissões + auditoria.

## Fluxo operacional

Cliente → Orçamento → Aprovação → Pedido → Produção → Pronto → Entrega → Financeiro

## Segurança

Não coloque senhas, tokens ou chaves de API no front-end. Integrações como WhatsApp oficial, emissão fiscal e banco de dados devem ficar no backend.
