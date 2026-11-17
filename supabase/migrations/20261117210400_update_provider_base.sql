CREATE OR REPLACE FUNCTION public.update_provider_base(
  p_current_company text,
  p_current_base_phone text,
  p_province text,
  p_base_name text,
  p_base_phone text,
  p_manager text,
  p_zone text
)
RETURNS integer
LANGUAGE plpgsql
SET search_path = public, pg_temp
AS $$
DECLARE
  updated_count integer;
BEGIN
  UPDATE public.proveedores
  SET
    empresa = p_base_name || ' ' || p_base_phone,
    nombre = CASE
      WHEN regexp_replace(coalesce(telefono, ''), '\D', '', 'g')
        = regexp_replace(coalesce(p_current_base_phone, ''), '\D', '', 'g')
        AND coalesce(p_current_base_phone, '') <> ''
      THEN p_manager
      ELSE nombre
    END,
    telefono = CASE
      WHEN regexp_replace(coalesce(telefono, ''), '\D', '', 'g')
        = regexp_replace(coalesce(p_current_base_phone, ''), '\D', '', 'g')
        AND coalesce(p_current_base_phone, '') <> ''
      THEN p_base_phone
      ELSE telefono
    END,
    zona = p_zone,
    notas = CASE
      WHEN coalesce(notas, '') LIKE 'Contacto de empresa:%'
        AND position('|' in notas) > 0
      THEN 'Contacto de empresa: ' || p_manager
        || substring(notas from position('|' in notas))
      WHEN coalesce(notas, '') LIKE 'Contacto de empresa:%'
      THEN 'Contacto de empresa: ' || p_manager
      ELSE 'Contacto de empresa: ' || p_manager
        || CASE WHEN coalesce(notas, '') = '' THEN '' ELSE '|' || notas END
    END
  WHERE empresa = p_current_company
    AND p_province = ANY(provincias);

  GET DIAGNOSTICS updated_count = ROW_COUNT;
  RETURN updated_count;
END;
$$;

REVOKE ALL ON FUNCTION public.update_provider_base(text, text, text, text, text, text, text)
  FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_provider_base(text, text, text, text, text, text, text)
  TO service_role;
