-- NEXA ERP - suporte à importação integral da planilha NEXAPRINT
-- Execute este arquivo no SQL Editor do projeto Supabase ANTES de usar o novo importador.
-- Não apaga produtos existentes.

BEGIN;

ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS configuracao text;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS tamanho text;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS material text;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS acabamento text;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS prazo_producao text;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS peso numeric;
ALTER TABLE public.produtos ADD COLUMN IF NOT EXISTS import_chave text;

-- A chave anterior por nome impede que o mesmo produto tenha várias configurações/lotes.
-- O índice antigo é removido somente se existir.
DROP INDEX IF EXISTS public.produtos_nome_idx;

-- Compatibilidade caso a unicidade por nome tenha sido criada como constraint.
DO $$
DECLARE
    c record;
BEGIN
    FOR c IN
        SELECT conname
        FROM pg_constraint
        WHERE conrelid = 'public.produtos'::regclass
          AND contype = 'u'
          AND pg_get_constraintdef(oid) ILIKE '%(nome)%'
    LOOP
        EXECUTE format('ALTER TABLE public.produtos DROP CONSTRAINT IF EXISTS %I', c.conname);
    END LOOP;
END $$;

-- Gera uma chave estável para os registros existentes.
-- A chave considera os campos que definem a configuração comercial/quantidade.
UPDATE public.produtos
SET import_chave = lower(
    concat_ws(
        E'\x1f',
        trim(coalesce(nome, '')),
        trim(coalesce(categoria, '')),
        trim(coalesce(configuracao, '')),
        trim(coalesce(tamanho, '')),
        trim(coalesce(material, '')),
        trim(coalesce(tipo_impressao, '')),
        trim(coalesce(acabamento, '')),
        trim(coalesce(prazo_producao, '')),
        coalesce(lote_qtd, 1)::text
    )
)
WHERE import_chave IS NULL OR trim(import_chave) = '';

-- Se a base já possuir linhas antigas idênticas segundo a nova chave,
-- mantém a primeira e deixa as demais com chave NULL para não apagar dados.
WITH duplicadas AS (
    SELECT id,
           row_number() OVER (PARTITION BY import_chave ORDER BY id) AS rn
    FROM public.produtos
    WHERE import_chave IS NOT NULL
)
UPDATE public.produtos p
SET import_chave = NULL
FROM duplicadas d
WHERE p.id = d.id AND d.rn > 1;

CREATE UNIQUE INDEX IF NOT EXISTS produtos_import_chave_idx
    ON public.produtos (import_chave)
    WHERE import_chave IS NOT NULL;

COMMIT;
