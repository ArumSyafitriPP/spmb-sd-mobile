
from logging.config import fileConfig
from pathlib import Path
import sys

from sqlalchemy import engine_from_config, pool
from alembic import context

# ==========================================
# 1. MENENTUKAN LOKASI PROJECT FASTAPI
# ==========================================

BASE_DIR = Path(__file__).resolve().parents[1]

if str(BASE_DIR) not in sys.path:
    sys.path.insert(0, str(BASE_DIR))


# ==========================================
# 2. IMPORT DATABASE DAN MODEL
# ==========================================

from database import DATABASE_URL
from models import Base, User, RefreshSession


# ==========================================
# 3. KONFIGURASI ALEMBIC
# ==========================================

config = context.config

config.set_main_option(
    "sqlalchemy.url",
    DATABASE_URL.render_as_string(
        hide_password=False
    ).replace("%", "%%")
)


# ==========================================
# 4. KONFIGURASI LOGGING
# ==========================================

if config.config_file_name is not None:
    fileConfig(config.config_file_name)


# ==========================================
# 5. METADATA SQLALCHEMY
# ==========================================

target_metadata = Base.metadata


# ==========================================
# 6. MIGRASI OFFLINE
# ==========================================

def run_migrations_offline() -> None:
    url = config.get_main_option("sqlalchemy.url")

    context.configure(
        url=url,
        target_metadata=target_metadata,
        literal_binds=True,
        dialect_opts={"paramstyle": "named"},
    )

    with context.begin_transaction():
        context.run_migrations()


# ==========================================
# 7. MIGRASI ONLINE
# ==========================================

def run_migrations_online() -> None:
    connectable = engine_from_config(
        config.get_section(
            config.config_ini_section, {}
        ),
        prefix="sqlalchemy.",
        poolclass=pool.NullPool,
    )

    with connectable.connect() as connection:
        context.configure(
            connection=connection,
            target_metadata=target_metadata,
        )

        with context.begin_transaction():
            context.run_migrations()


# ==========================================
# 8. MENJALANKAN MIGRASI
# ==========================================

if context.is_offline_mode():
    run_migrations_offline()
else:
    run_migrations_online()
