create table notifications (
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null,
  
  id                bigserial primary key,
  correlation_id    VARCHAR(100),
  status            varchar(20) not null default 'QUEUED', -- PENDING|SENT|FAILED

  level             varchar(10) not null check (level in ('INFO', 'SUCCESS', 'ERROR')),
  
  title             varchar(255) not null,
  message           text not null,

  metadata          jsonb not null default '{}'::jsonb,
  
);

  

-- create notifications when service call /notifications/notify
-- notifications 