# Diagnóstico del aviso «Status Tray Plugin» en XFCE

Necesito recopilar información del escritorio remoto donde aparece el aviso **“Plugin `Status Tray Plugin` unexpectedly left the panel”**. El objetivo es identificar por qué se cierra el complemento de bandeja de XFCE; por ahora, no cambies la configuración del panel ni elimines el complemento.

## Datos de la sesión

Indica:

- La imagen Docker completa (`repositorio:tag`).
- Si el aviso aparece al iniciar sesión o después de abrir una aplicación concreta. Si ocurre al abrir una app, indica cuál.
- Si aparece espontáneamente, si se repite tras pulsar **Execute** o cuántas veces lo has visto.

## Salida técnica

Abre una terminal en esa misma sesión gráfica y ejecuta este bloque como el usuario del escritorio:

```bash
{
  echo '=== Fecha ==='
  date -Is
  echo '=== Usuario y sesión ==='
  id
  echo "DISPLAY=$DISPLAY"
  echo '=== Versiones XFCE ==='
  xfce4-panel --version
  dpkg-query -W xfce4-panel
  echo '=== Elementos del panel ==='
  xfconf-query -c xfce4-panel -p /panels/panel-1/plugin-ids
  xfconf-query -c xfce4-panel -lv | grep -Ei 'systray|status' || true
  echo '=== Errores recientes del panel ==='
  grep -iE 'xfce4-panel|systray|status tray|segfault|core dumped' \
    ~/.xsession-errors ~/.cache/sessions/* 2>/dev/null | tail -100 || true
} 2>&1
```

Copia y envía toda la salida junto con los datos de la sesión. Si el aviso reaparece, conserva una captura y anota si pulsaste **Execute**. No pulses **Remove** mientras recopilamos el diagnóstico.
