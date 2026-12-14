ALTER TABLE orders ADD COLUMN reminder2_sent_at INTEGER;
ALTER TABLE orders ADD COLUMN reminder2_lock INTEGER NOT NULL DEFAULT 0;
UPDATE orders SET reminder2_sent_at=created_at WHERE created_at<=CAST(strftime('%s','now') AS INTEGER)-3600;
