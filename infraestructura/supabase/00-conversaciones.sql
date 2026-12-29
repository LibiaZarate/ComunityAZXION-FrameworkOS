-- ============================================================
-- CONVERSACIONES · contacto, hilo y mensajes
-- Se aplica antes de 05-comercial.sql cuando la instancia usa las rutinas de
-- skills/laboratorio-conversacional-diario. Una base aislada por negocio.
-- ============================================================

create extension if not exists "pgcrypto";

do $$ begin
  create type canal_t as enum ('whatsapp','instagram','facebook','web','telefono','presencial','otro');
exception when duplicate_object then null; end $$;

do $$ begin
  create type actor_t as enum ('contacto','agente','humano','sistema');
exception when duplicate_object then null; end $$;

-- ── CONTACTO: la identidad es la llave del canal (teléfono o usuario), no el nombre ──
create table if not exists contacto (
  id            uuid primary key default gen_random_uuid(),
  telefono      text not null unique,
  nombre        text,
  canal_origen  canal_t not null default 'whatsapp',
  creado_en     timestamptz not null default now(),
  actualizado_en timestamptz not null default now()
);

-- ── CONVERSACIÓN: el hilo. La memoria del agente vive aquí ──
create table if not exists conversacion (
  id            uuid primary key default gen_random_uuid(),
  contacto_id   uuid not null references contacto(id) on delete cascade,
  canal         canal_t not null default 'whatsapp',
  abierta       boolean not null default true,
  resumen       text,                    -- memoria destilada, no el hilo completo
  creado_en     timestamptz not null default now(),
  cerrada_en    timestamptz
);
create index if not exists ix_conversacion_contacto on conversacion(contacto_id);
create index if not exists ix_conversacion_abierta  on conversacion(abierta) where abierta;

create table if not exists mensaje (
  id              uuid primary key default gen_random_uuid(),
  conversacion_id uuid not null references conversacion(id) on delete cascade,
  actor           actor_t not null,
  cuerpo          text not null,
  enviado_en      timestamptz not null default now(),
  meta            jsonb not null default '{}'::jsonb
);
create index if not exists ix_mensaje_conv on mensaje(conversacion_id, enviado_en desc);

-- La rutina diaria usa este id para no guardar dos veces el mismo mensaje.
create unique index if not exists ux_mensaje_zernio on mensaje ((meta->>'zernio_id'))
  where meta ? 'zernio_id';

-- RLS: falla cerrada. Sin políticas, la llave pública no lee nada.
alter table contacto     enable row level security;
alter table conversacion enable row level security;
alter table mensaje      enable row level security;
