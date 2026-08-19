#!/bin/bash
set -e

cat > /tmp/odoo.conf << EOF
[options]
db_host = ${PGHOST:-localhost}
db_port = ${PGPORT:-5432}
db_user = ${PGUSER:-odoo}
db_password = ${PGPASSWORD:-odoo}
db_name = ${PGDATABASE:-odoo}

addons_path = /opt/odoo/addons,/opt/odoo/custom_addons
data_dir = /var/lib/odoo

http_port = ${PORT:-8069}
http_interface = 0.0.0.0
admin_passwd = ${ODOO_MASTER_PASSWORD:-admin}

logfile =
log_level = info

workers = ${ODOO_WORKERS:-2}
max_cron_threads = 1
list_db = False
EOF

echo "✅ Config generated — DB: ${PGDATABASE} @ ${PGHOST}:${PGPORT}"
echo "🚀 Starting Odoo on port ${PORT:-8069}..."

exec python /opt/odoo/odoo-bin -c /tmp/odoo.conf "$@"
