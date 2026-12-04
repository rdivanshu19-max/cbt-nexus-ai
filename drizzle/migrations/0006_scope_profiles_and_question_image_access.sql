DROP POLICY IF EXISTS "Profiles viewable by everyone" ON public.profiles;
CREATE POLICY "Users and admins can view profiles"
  ON public.profiles FOR SELECT TO authenticated
  USING (
    auth.uid() = user_id
    OR public.has_role(auth.uid(), 'admin'::public.app_role)
  );

DROP POLICY IF EXISTS "Authenticated users can view PDFs" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated users can upload PDFs" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated can upload question images" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated can update question images" ON storage.objects;
DROP POLICY IF EXISTS "Authenticated can delete question images" ON storage.objects;

CREATE POLICY "Owners and admins upload question images"
  ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (
    bucket_id = 'question-images'
    AND (
      public.has_role(auth.uid(), 'admin'::public.app_role)
      OR (
        (storage.foldername(name))[1] = 'voice'
        AND (storage.foldername(name))[2] = auth.uid()::text
      )
    )
  );

CREATE POLICY "Owners and admins update question images"
  ON storage.objects FOR UPDATE TO authenticated
  USING (
    bucket_id = 'question-images'
    AND (
      public.has_role(auth.uid(), 'admin'::public.app_role)
      OR (
        (storage.foldername(name))[1] = 'voice'
        AND (storage.foldername(name))[2] = auth.uid()::text
      )
    )
  )
  WITH CHECK (
    bucket_id = 'question-images'
    AND (
      public.has_role(auth.uid(), 'admin'::public.app_role)
      OR (
        (storage.foldername(name))[1] = 'voice'
        AND (storage.foldername(name))[2] = auth.uid()::text
      )
    )
  );

CREATE POLICY "Owners and admins delete question images"
  ON storage.objects FOR DELETE TO authenticated
  USING (
    bucket_id = 'question-images'
    AND (
      public.has_role(auth.uid(), 'admin'::public.app_role)
      OR (
        (storage.foldername(name))[1] = 'voice'
        AND (storage.foldername(name))[2] = auth.uid()::text
      )
    )
  );