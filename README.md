# AmbuTrack

Sistema de gestión de ambulancias y servicios de emergencia desarrollado con Flutter y Supabase.

## Características

- Autenticación con email/password
- Manejo de roles (Admin, Coordinador, TES, TTS)
- Gestión de vehículos
- Gestión de servicios
- Gestión de pacientes
- Gestión de traslados
- Control de acceso basado en roles

## Configuración

### 1. Requisitos previos

- Flutter SDK >= 3.0.0
- Cuenta de Supabase

### 2. Configurar Supabase

1. Crea un proyecto en [Supabase](https://supabase.com)
2. Crea las siguientes tablas en tu base de datos:

```sql
-- Tabla usuarios
CREATE TABLE usuarios (
  uid UUID PRIMARY KEY REFERENCES auth.users(id),
  nombre TEXT NOT NULL,
  apellidos TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  rol TEXT NOT NULL CHECK (rol IN ('admin', 'coordinador', 'tes', 'tts')),
  telefono TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla vehiculos
CREATE TABLE vehiculos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  activo BOOLEAN DEFAULT true,
  ano INTEGER,
  camilla INTEGER DEFAULT 0,
  conductor TEXT,
  equipamiento TEXT,
  estado TEXT DEFAULT 'disponible',
  fecha_adquisicion DATE,
  fecha_ultimo_mantenimiento DATE,
  proximo_mantenimiento DATE,
  ubicacion TEXT,
  kilometraje INTEGER DEFAULT 0,
  marca TEXT NOT NULL,
  matricula TEXT NOT NULL UNIQUE,
  modelo TEXT NOT NULL,
  numero_serie TEXT,
  sentado INTEGER DEFAULT 0,
  silla_ruedas INTEGER DEFAULT 0,
  tipo TEXT DEFAULT 'ambulancia',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla servicios
CREATE TABLE servicios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo_servicio TEXT NOT NULL,
  descripcion TEXT,
  fecha_hora TIMESTAMP WITH TIME ZONE NOT NULL,
  direccion TEXT NOT NULL,
  estado TEXT DEFAULT 'pendiente',
  vehiculo_id UUID REFERENCES vehiculos(id),
  conductor_id UUID REFERENCES usuarios(uid),
  sanitario_id UUID REFERENCES usuarios(uid),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla pacientes
CREATE TABLE pacientes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre TEXT NOT NULL,
  apellidos TEXT NOT NULL,
  dni TEXT,
  fecha_nacimiento DATE,
  telefono TEXT,
  direccion TEXT,
  observaciones TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla traslados
CREATE TABLE traslados (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  paciente_id UUID REFERENCES pacientes(id),
  vehiculo_id UUID REFERENCES vehiculos(id),
  conductor_id UUID REFERENCES usuarios(uid),
  sanitario_id UUID REFERENCES usuarios(uid),
  origen TEXT NOT NULL,
  destino TEXT NOT NULL,
  fecha_hora TIMESTAMP WITH TIME ZONE NOT NULL,
  estado TEXT DEFAULT 'programado',
  observaciones TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

3. Configura RLS (Row Level Security) según tus necesidades

### 3. Configurar variables de entorno

Ejecuta la app con las variables de entorno de Supabase:

```bash
flutter run --dart-define=SUPABASE_URL=tu_url --dart-define=SUPABASE_ANON_KEY=tu_anon_key
```

O modifica directamente en `lib/main.dart`:

```dart
await Supabase.initialize(
  url: 'TU_SUPABASE_URL',
  anonKey: 'TU_SUPABASE_ANON_KEY',
);
```

### 4. Instalar dependencias

```bash
flutter pub get
```

### 5. Ejecutar la app

```bash
flutter run
```

## Estructura del proyecto

```
lib/
├── blocs/           # BLoC para manejo de estado
│   ├── auth/
│   ├── vehiculos/
│   ├── servicios/
│   ├── pacientes/
│   └── traslados/
├── models/          # Modelos de datos
├── pages/           # Páginas de la UI
│   ├── auth/
│   ├── home/
│   ├── vehiculos/
│   ├── servicios/
│   ├── pacientes/
│   └── traslados/
├── repositories/    # Repositorios para acceso a datos
├── services/        # Servicios (Supabase)
├── utils/           # Utilidades y constantes
└── widgets/         # Widgets reutilizables
```

## Roles y permisos

| Rol | Permisos |
|-----|----------|
| Admin | Acceso total |
| Coordinador | Gestión completa de servicios, vehículos y usuarios |
| TES | Ver servicios asignados, actualizar mantenimientos |
| TTS | Ver servicios/traslados asignados |

## Licencia

Proyecto privado - Todos los derechos reservados.
