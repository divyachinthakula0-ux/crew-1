-- Safe placeholder data only. No real personal information.
-- Re-runnable: fixed IDs + ON CONFLICT DO NOTHING.

INSERT INTO users (id, name, email, password_hash) VALUES
 ('11111111-1111-4111-8111-111111111111','Test User One','user1@example.com','TEST_ONLY_NOT_A_REAL_HASH'),
 ('22222222-2222-4222-8222-222222222222','Test User Two','user2@example.com','TEST_ONLY_NOT_A_REAL_HASH')
ON CONFLICT DO NOTHING;

INSERT INTO projects (id, user_id, title, description, status) VALUES
 ('aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','11111111-1111-4111-8111-111111111111',
  'Sample Project','Dummy project for database testing','open')
ON CONFLICT DO NOTHING;

INSERT INTO orders (id, user_id, project_id, status, total_amount) VALUES
 (1,'11111111-1111-4111-8111-111111111111','aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','PENDING',1499.00)
ON CONFLICT DO NOTHING;
SELECT setval(pg_get_serial_sequence('orders','id'), GREATEST((SELECT MAX(id) FROM orders),1));

INSERT INTO payments (id, order_id, amount, payment_method, payment_status, transaction_reference) VALUES
 (1,1,1499.00,'TEST','PENDING','TEST-TXN-001')
ON CONFLICT DO NOTHING;
SELECT setval(pg_get_serial_sequence('payments','id'), GREATEST((SELECT MAX(id) FROM payments),1));

INSERT INTO files (user_id, project_id, file_name, file_path, file_type)
SELECT '11111111-1111-4111-8111-111111111111','aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
       'sample.pdf','/test/sample.pdf','application/pdf'
WHERE NOT EXISTS (SELECT 1 FROM files WHERE file_path='/test/sample.pdf');

INSERT INTO reviews (project_id, user_id, rating, comment)
SELECT 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa','22222222-2222-4222-8222-222222222222',5,'Test review'
WHERE NOT EXISTS (SELECT 1 FROM reviews WHERE comment='Test review');

INSERT INTO notifications (user_id, message)
SELECT '11111111-1111-4111-8111-111111111111','Welcome (test notification)'
WHERE NOT EXISTS (SELECT 1 FROM notifications WHERE message='Welcome (test notification)');
