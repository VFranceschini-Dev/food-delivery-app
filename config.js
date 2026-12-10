/* Configuración compartida por index.html, listo.html y admin.html */
var SB_URL="https://ofemzwouatededrpmfql.supabase.co";;
var SB_KEY="sb_publishable_2NhPBcSA_CujybwClh59ag_Bd9MZ9k1"; /* clave pública: la seguridad la dan las políticas RLS (ver supabase/schema.sql) */
var SITE="https://don-salvatore.vercel.app/";
var ADMIN="donsalvatore.trattoria@gmail.com";
var ALIAS="don.salvatore.bru";
var TITULAR="";   /* opcional: titular de la cuenta o billetera */
var PHONES=[{n:"3624552301",w:"5493624552301"}];
var ORIGEN={lat:-27.4029179,lng:-58.982476};   /* ubicación del local (Google Maps) */
/* Costo de envío estilo Uber Moto: BASE + KM × distancia por calles desde el local, con un mínimo.
   Se redondea a $100. Más lejos que ENVIO_MAX_KM queda "a confirmar". Valores a calibrar con cotizaciones reales. */
var ENVIO_BASE=1000;
var ENVIO_KM=600;
var ENVIO_MIN=2000;
var ENVIO_MAX_KM=12;
