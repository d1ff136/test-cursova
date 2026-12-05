-- ============================================================
-- Міграція: додає роль користувача (user/admin) до ВЖЕ ІСНУЮЧОЇ
-- таблиці users, не чіпаючи наявні дані (users, matches, rounds...)
-- Застосувати:
--   psql -U mmr_user -d mmr_db -f sql/migrations/001_add_user_role.sql
-- (або виконати цей текст просто в консолі DataGrip)
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'user_role') THEN
        CREATE TYPE user_role AS ENUM ('user', 'admin');
    END IF;
END$$;

ALTER TABLE users
    ADD COLUMN IF NOT EXISTS role user_role NOT NULL DEFAULT 'user';
