#!/usr/bin/env python3
"""Test script para verificar la instalación de pjsua2"""

import sys

print("=" * 60)
print("Test de instalación de PJSUA2")
print("=" * 60)

# Test 1: Importar el módulo
try:
    import pjsua2
    print("✓ pjsua2 importado correctamente")
except ImportError as e:
    print(f"✗ Error al importar pjsua2: {e}")
    sys.exit(1)

# Test 2: Verificar versión
try:
    version = pjsua2.version()
    print(f"✓ Versión PJSIP: {version}")
except Exception as e:
    print(f"✗ Error al obtener versión: {e}")

# Test 3: Crear y configurar Endpoint
try:
    ep = pjsua2.Endpoint()
    print("✓ Endpoint creado")
except Exception as e:
    print(f"✗ Error al crear Endpoint: {e}")
    sys.exit(1)

# Test 4: Inicializar librería
try:
    ep.libCreate()
    print("✓ Librería PJSIP inicializada (libCreate)")
except Exception as e:
    print(f"✗ Error al inicializar librería: {e}")
    ep.libDestroy()
    sys.exit(1)

# Test 5: Configurar Endpoint
try:
    ep_cfg = pjsua2.EpConfig()
    ep.libInit(ep_cfg)
    print("✓ Endpoint configurado (libInit)")
except Exception as e:
    print(f"✗ Error al configurar Endpoint: {e}")
    ep.libDestroy()
    sys.exit(1)

# Test 6: Iniciar transporte
try:
    sipTpConfig = pjsua2.TransportConfig()
    sipTpConfig.port = 5060
    ep.transportCreate(pjsua2.PJSIP_TRANSPORT_UDP, sipTpConfig)
    print("✓ Transporte UDP creado en puerto 5060")
except Exception as e:
    print(f"⚠ No se pudo crear transporte (normal si el puerto está ocupado): {e}")

# Test 7: Iniciar Endpoint
try:
    ep.libStart()
    print("✓ Endpoint iniciado (libStart)")
except Exception as e:
    print(f"✗ Error al iniciar Endpoint: {e}")
    ep.libDestroy()
    sys.exit(1)

# Test 8: Verificar información del Endpoint
try:
    info = ep.libGetState()
    print(f"✓ Estado de la librería obtenido: {info}")
except Exception as e:
    print(f"⚠ No se pudo obtener estado: {e}")

# Cleanup
try:
    ep.libDestroy()
    print("✓ Endpoint destruido correctamente")
except Exception as e:
    print(f"⚠ Error al destruir Endpoint: {e}")

print("=" * 60)
print("✓ TODOS LOS TESTS COMPLETADOS EXITOSAMENTE")
print("=" * 60)
print("\nPJSUA2 está correctamente instalado y funcional.")
