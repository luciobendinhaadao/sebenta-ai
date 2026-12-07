-- AdministraÃ§Ã£o segura do Passe VIP do Sebenta.ai
-- Executada no projecto Supabase gsudzeqzddctwmpkpcgn.
create or replace function public.admin_activate_vip(p_email text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_admin_email text := lower(coalesce(auth.jwt() ->> 'email', ''));
  v_target_email text := lower(trim(coalesce(p_email, '')));
  v_target_id uuid;
  v_expiry timestamptz;
begin
  if v_admin_email <> 'quiryrich@gmail.com' then
    raise exception 'Acesso negado.' using errcode = '42501';
  end if;
  if v_target_email = '' then
    raise exception 'Indica o e-mail do estudante.';
  end if;
  select u.id into v_target_id
    from auth.users as u
   where lower(u.email) = v_target_email
   limit 1;
  if v_target_id is null then
    raise exception 'Não existe uma conta registada com esse e-mail.';
  end if;
  v_expiry := now() + interval '6 months';
  insert into public.profiles (id, is_vip, vip_expires_at, updated_at)
  values (v_target_id, true, v_expiry, now())
  on conflict (id) do update
    set is_vip = true,
        vip_expires_at = excluded.vip_expires_at,
        updated_at = now();
  return jsonb_build_object('success', true, 'email', v_target_email, 'vip_expires_at', v_expiry);
end;
$$;
revoke all on function public.admin_activate_vip(text) from public;
revoke all on function public.admin_activate_vip(text) from anon;
grant execute on function public.admin_activate_vip(text) to authenticated;
