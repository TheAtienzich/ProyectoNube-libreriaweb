#!/bin/bash
dnf install -y nginx
systemctl enable --now nginx
cat > /usr/share/nginx/html/index.html <<EOF
<!doctype html>
<html lang="es">
<head>
 <meta charset="utf-8">
 <title>Librería Tinta</title>
</head>
<body>
 <h1>Librería Tinta - Servidor 2</h1>
 <p>Tu librería de barrio.</p>
<p>Horario. 10:00-21:00</p>
<p>Dirección: C/Alicante 21</p> 
<p>Recomendación: Proyect Hail Mary (Andy Weir)</p>
 <hr>
<small>Desplegado por Alvaro en el servidor $(hostname) el $(date '+%d/%m/%Y %H:%M')</small>
</body>
</html>
EOF