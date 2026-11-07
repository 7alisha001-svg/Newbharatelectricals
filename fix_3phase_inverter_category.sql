-- Fix: Move AQ SUPER CHARGE 1775 from "Inverters" to "3-Phase Inverters"
-- Root cause: Product was assigned to wrong category in the database.
-- This ensures the product appears ONLY under 3 Phase Inverters, not under regular Inverters.

UPDATE public.products
SET category = '3-Phase Inverters'
WHERE name = 'AQ SUPER CHARGE 1775'
  AND category = 'Inverters';

-- Verify the fix
SELECT id, name, category, brand, status
FROM public.products
WHERE name IN ('AN Xcel 20KVA/16KW', 'AQ SUPER CHARGE 1775', 'AN Xcel 25kVA/20kW')
ORDER BY category, name;

-- Verify all 3-Phase Inverters products
SELECT id, name, category
FROM public.products
WHERE category = '3-Phase Inverters'
ORDER BY name;

-- Verify no 3-Phase Inverters products leaked into regular Inverters
SELECT id, name, category
FROM public.products
WHERE category = 'Inverters'
  AND name IN ('AN Xcel 20KVA/16KW', 'AQ SUPER CHARGE 1775', 'AN Xcel 25kVA/20kW');
