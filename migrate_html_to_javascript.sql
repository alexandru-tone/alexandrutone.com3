-- Replace the `html` tag with `javascript` on the tutorial table.
-- Run ONCE per database, after taking a backup:
--   mysqldump -u USER -p DB_NAME tutorial > tutorial_backup.sql
-- (If you also run migrate_symfony_to_python.sql, the order does not matter.)
--
-- Tutorials that were tagged only `html` stay in the table but end up with no tag
-- (they are shown only when no tag filter is selected).

ALTER TABLE `tutorial` ADD COLUMN `javascript` TINYINT(1) DEFAULT NULL AFTER `html`;
ALTER TABLE `tutorial` DROP COLUMN `html`;

-- OPTIONAL: delete tutorials that have no tag left (the old html-only ones).
-- Review first:   SELECT id, title FROM tutorial WHERE COALESCE(javascript,0)+COALESCE(php,0)+COALESCE(mysql,0)+COALESCE(linux,0)+COALESCE(python,0) = 0;
-- DELETE FROM `tutorial` WHERE COALESCE(javascript,0)+COALESCE(php,0)+COALESCE(mysql,0)+COALESCE(linux,0)+COALESCE(python,0) = 0;
