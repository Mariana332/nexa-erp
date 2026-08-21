# Nexa ERP

ERP especializado para gráficas. O IXC é usado apenas como referência de profundidade de produto e integração entre áreas; o Nexa não reproduz código, identidade ou módulos de telecom.

## Módulos

- CRM e Leads
- Clientes e histórico 360°
- Vendedores e comissão
- Produtos e serviços
- Orçamentos e impressão
- Conversão de orçamento em pedido
- Vendas e pedidos
- Produção: pré-produção, arte, aprovação, impressão, acabamento, conferência e embalagem
- Estoque e insumos
- Compras e fornecedores
- Financeiro: contas a receber/pagar e baixas
- Entregas e retiradas
- Relatórios
- Usuários e perfis
- Configurações
- Backup e restauração
- Auditoria local

## Fluxo principal

```text
Lead → Cliente → Orçamento → Aprovação → Pedido → Ordem de Produção
→ Arte → Aprovação → Impressão → Acabamento → Conferência
→ Embalagem → Entrega/Retirada → Financeiro
```

## Publicação

GitHub Pages: **Settings → Pages → Deploy from a branch → `main` → `/ (root)`**.

## Estado técnico

A versão atual é um ERP front-end/MVP operacional e usa `localStorage` para persistência. Isso permite testar o sistema pelo GitHub Pages, mas não substitui uma arquitetura multiusuário de produção.

Para produção, a próxima camada deve ser:

```text
Next.js/React → API/Backend → PostgreSQL → Storage → Integrações
```

Com autenticação, RBAC, auditoria server-side, backups, arquivos, WhatsApp oficial, pagamentos e emissão fiscal conforme a operação da gráfica.

Nunca coloque senhas, tokens ou chaves de API no front-end público.

**Nexa ERP — gestão integrada para gráficas.**

<!-- trigger: Gestão importer -->
