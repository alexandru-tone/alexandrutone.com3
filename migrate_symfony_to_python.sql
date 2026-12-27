-- Replace the `symfony` tag with `python` on the tutorial table.
-- Run ONCE per database, after taking a backup:
--   mysqldump -u USER -p DB_NAME tutorial > tutorial_backup.sql
--
-- Tutorials that were tagged only `symfony` stay in the table but end up with no tag
-- (they are shown only when no tag filter is selected).

ALTER TABLE `tutorial`
    ADD COLUMN `python` TINYINT(1) DEFAULT NULL AFTER `linux`,
    DROP COLUMN `symfony`;

-- OPTIONAL: also delete tutorials that have no tag left (i.e. the old Symfony-only ones).
-- Review first:   SELECT id, title FROM tutorial WHERE COALESCE(html,0)+COALESCE(php,0)+COALESCE(mysql,0)+COALESCE(linux,0)+COALESCE(python,0) = 0;
-- DELETE FROM `tutorial` WHERE COALESCE(html,0)+COALESCE(php,0)+COALESCE(mysql,0)+COALESCE(linux,0)+COALESCE(python,0) = 0;
