DROP POLICY IF EXISTS "Series tests viewable" ON public.series_tests;
CREATE POLICY "Published series tests viewable"
ON public.series_tests
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.test_series AS s
    WHERE s.id = series_tests.series_id
      AND s.is_published IS TRUE
  )
  OR public.has_role(auth.uid(), 'admin'::public.app_role)
);

DROP POLICY IF EXISTS "Partners viewable" ON public.coaching_partners;
CREATE POLICY "Partners with published series viewable"
ON public.coaching_partners
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.test_series AS s
    WHERE s.coaching_id = coaching_partners.id
      AND s.is_published IS TRUE
  )
  OR public.has_role(auth.uid(), 'admin'::public.app_role)
);

DROP POLICY IF EXISTS "Authenticated users read chapter weightage" ON public.chapter_weightage;
CREATE POLICY "Admins read chapter weightage"
ON public.chapter_weightage
FOR SELECT
TO authenticated
USING (public.has_role(auth.uid(), 'admin'::public.app_role));