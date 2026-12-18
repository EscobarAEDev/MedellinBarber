CREATE TABLE users(
    id SERIAL PRIMARY KEY ,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password_hash TEXT NOT NULL,
    roles VARCHAR(20) NOT NULL DEFAULT 'CLIENT' CHECK (roles IN ('ADMIN' , 'BARBER' , 'CLIENTE ')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

CREATE TABLE barbers (
    id SERIAL PRIMARY KEY ,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    especialidad VARCHAR(100),
    ESTADO_BARB BOOLEAN DEFAULT TRUE
);

CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    duration_minutes INTEGER NOT NULL CHECK(duration_minutes > 0 ),
    precio NUMERIC (10 , 2) NOT NULL CHECK (precio >= 0),
    Estado_servicio BOOLEAN DEFAULT TRUE
);

CREATE TABLE team(
    id SERIAL PRIMARY KEY ,
    cliente_id INTEGER NOT NULL REFERENCES users(id),
    barber_id INTEGER NOT NULL REFERENCES barbers(id),
    servicios_id INTEGER NOT NULL REFERENCES services(id),
    inicio TIMESTAMP NOT NULL,
    fin TIMESTAMP NOT NULL,
    statuss VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE ' CHECK (statuss IN ('PENDIENTE' , ' CONFIRMADO' , 'CANCELADO')),
    notes TEXT,
    fecha_Creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO services (Nombre ,duration_minutes,precio) VALUES ('Corte Clásico', 30, 25.00),
('Corte + Barba', 45, 40.00),('Diseño de Cejas / Perfilado', 15, 15.00);