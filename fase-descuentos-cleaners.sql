-- ============================================================
--  STAY HERE PR — Descuentos a las cleaners
--  Un gasto administrativo que se le RESTA a la cleaner en su
--  factura (ej. una retencion que no se le retuvo a tiempo).
--
--  Se guarda como un envio tipo 'expense' con el total en
--  NEGATIVO, para que toda la matematica que ya existe lo reste
--  sola, mas esta bandera para enseñarlo aparte y mandarlo a
--  QuickBooks con su propia descripcion y su propia cuenta.
--
--  La cuenta sale de qbo_account_id, que ya existe en la tabla.
--  No toca el 10%: la retencion se calcula sobre los servicios.
--  Pegar en: Supabase -> SQL Editor -> Run
-- ============================================================

alter table submissions
  add column if not exists is_deduction boolean not null default false;

comment on column submissions.is_deduction is
  'true = descuento administrativo que se le resta a la cleaner. El total va en negativo y la cuenta en qbo_account_id.';

-- ============================================================
--  FIN
-- ============================================================
