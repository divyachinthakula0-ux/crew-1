-- 004: Payments (PostgreSQL / Supabase)
-- No DROP TABLE here: running this file never deletes existing data.
CREATE TABLE IF NOT EXISTS payments (
    id                    BIGSERIAL PRIMARY KEY,
    order_id              BIGINT NOT NULL,
    amount                DECIMAL(10,2) NOT NULL,
    payment_method        VARCHAR(50) NOT NULL,
    payment_status        VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    transaction_reference VARCHAR(255) UNIQUE,
    paid_at               TIMESTAMP,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE RESTRICT,
    CONSTRAINT chk_payments_status
        CHECK (payment_status IN ('PENDING','SUCCESS','FAILED','REFUNDED')),
    CONSTRAINT chk_payments_amount
        CHECK (amount >= 0)
);
CREATE INDEX IF NOT EXISTS idx_payments_order_id ON payments(order_id);
