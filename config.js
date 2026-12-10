/* Configuración compartida por index.html, listo.html y admin.html */
var SB_URL="https://ofemzwouatededrpmfql.supabase.co";;
var SB_KEY="sb_publishable_2NhPBcSA_CujybwClh59ag_Bd9MZ9k1"; /* clave pública: la seguridad la dan las políticas RLS (ver supabase/schema.sql) */
var SITE="https://don-salvatore.vercel.app/";
var ADMIN="donsalvatore.trattoria@gmail.com";
var ALIAS="don.salvatore.bru";
var TITULAR="";   /* opcional: titular de la cuenta o billetera */
var PHONES=[{n:"3624552301",w:"5493624552301"}];
var ORIGEN={lat:-27.4029179,lng:-58.982476};   /* ubicación del local (Google Maps) */
/* Costo de envío por tramos según la distancia por calles desde el local (km redondeados a 1 decimal).
   Menos de 0,8 km: sin cargo · 0,8 a 1,4 km: $ 2.500 · 1,5 a 3,5 km: $ 4.000 · 3,6 a 6 km: $ 5.800 · más de 6 km: a confirmar. */
var ENVIO_TRAMOS=[{hasta:0.7,precio:0},{hasta:1.4,precio:2500},{hasta:3.5,precio:4000},{hasta:6,precio:5800}];
