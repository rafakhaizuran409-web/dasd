FROM python:3.12-slim

# ── System dependencies ────────────────────────────────────────────────────────
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq-dev \
    postgresql-client \
    gcc \
    g++ \
    build-essential \
    libldap2-dev \
    libsasl2-dev \
    libxml2-dev \
    libxslt1-dev \
    libjpeg-dev \
    libpng-dev \
    libfreetype6-dev \
    zlib1g-dev \
    libssl-dev \
    libffi-dev \
    curl \
    git \
    node-less \
    wkhtmltopdf \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

# ── Download Odoo 19 source dari GitHub (hanya source, bukan clone penuh) ──────
RUN curl -fsSL https://github.com/odoo/odoo/archive/refs/heads/19.0.tar.gz \
    | tar -xz -C /opt && \
    mv /opt/odoo-19.0 /opt/odoo

WORKDIR /opt/odoo

# ── Install Python dependencies ────────────────────────────────────────────────
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# ── Copy custom addon ──────────────────────────────────────────────────────────
COPY custom_addons/ /opt/odoo/custom_addons/

# ── Create user & data dir ─────────────────────────────────────────────────────
RUN useradd --system --no-create-home --shell /bin/false odoo && \
    mkdir -p /var/lib/odoo && \
    chown -R odoo:odoo /var/lib/odoo /opt/odoo

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

USER odoo
EXPOSE 8069

ENTRYPOINT ["/entrypoint.sh"]
