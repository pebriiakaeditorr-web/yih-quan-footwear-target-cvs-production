-- Jalankan sekali di Supabase SQL Editor untuk mengaktifkan live updates.
-- Aman dijalankan ulang.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_publication_tables
        WHERE pubname = 'supabase_realtime'
          AND schemaname = 'public'
          AND tablename = 'production_records'
    ) THEN
        ALTER PUBLICATION supabase_realtime
        ADD TABLE public.production_records;
    END IF;
END
$$;
