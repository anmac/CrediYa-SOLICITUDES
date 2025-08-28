-- ==========================
-- Tabla: Estados
-- ==========================
CREATE TABLE IF NOT EXISTS public.estados (
  id_estado UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(50) UNIQUE NOT NULL, -- Ej: Pendiente, Aprobado, Rechazado
  descripcion TEXT
);

-- ==========================
-- Tabla: Tipo de préstamo
-- ==========================
CREATE TABLE IF NOT EXISTS public.tipo_prestamo (
  id_tipo_prestamo UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre VARCHAR(50) UNIQUE NOT NULL, -- Ej: Personal, Hipotecario
  monto_minimo NUMERIC(15, 2) NOT NULL CHECK (monto_minimo >= 0),
  monto_maximo NUMERIC(15, 2) NOT NULL CHECK (monto_maximo > monto_minimo),
  tasa_interes NUMERIC(5, 2) NOT NULL CHECK (tasa_interes > 0), -- en %
  validacion_automatica BOOLEAN DEFAULT FALSE -- si aplica validación sin analista
);

-- ==========================
-- Tabla: Solicitud
-- ==========================
CREATE TABLE IF NOT EXISTS public.solicitud (
  id_solicitud UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  monto NUMERIC(15, 2) NOT NULL CHECK (monto > 0),
  plazo INT NOT NULL CHECK (plazo > 0), -- en meses
  email VARCHAR(150) NOT NULL, -- contacto del cliente
  id_estado UUID NOT NULL REFERENCES public.estados (id_estado),
  id_tipo_prestamo UUID NOT NULL REFERENCES public.tipo_prestamo (id_tipo_prestamo),
  fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);