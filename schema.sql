create table public.questions (
  id bigint generated always as identity primary key,
  topic text not null
    check (topic in ('sql', 'python', 'networking', 'it_systems')),
  question_de text not null,
  question_en text not null,
  options_de jsonb not null
    check (jsonb_array_length(options_de) = 4),
  options_en jsonb not null
    check (jsonb_array_length(options_en) = 4),
  correct_option text not null
    check (correct_option in ('A', 'B', 'C', 'D')),
  created_at timestamptz not null default now()
);

alter table public.questions enable row level security;
