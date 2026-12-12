DROP POLICY IF EXISTS media_read ON storage.objects;
CREATE POLICY media_read ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'media' AND (select public.has_role((select auth.uid()), 'admin'::public.app_role)));