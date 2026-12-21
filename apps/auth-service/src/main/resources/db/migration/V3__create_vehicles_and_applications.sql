CREATE TABLE vehicles (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id      UUID        NOT NULL REFERENCES users(id),
    brand        VARCHAR(50) NOT NULL,
    model        VARCHAR(50) NOT NULL,
    color        VARCHAR(30),
    plate_number VARCHAR(20) NOT NULL UNIQUE,
    seats        INT         NOT NULL CHECK (seats BETWEEN 1 AND 8)
);

CREATE TABLE driver_applications (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    vehicle_id     UUID        NOT NULL REFERENCES vehicles(id),
    license_number VARCHAR(50) NOT NULL,
    status         VARCHAR(20) NOT NULL DEFAULT 'PENDING'
                    CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
    reject_reason  VARCHAR(255),
    created_at     TIMESTAMP   NOT NULL DEFAULT now(),
    reviewed_at    TIMESTAMP
);