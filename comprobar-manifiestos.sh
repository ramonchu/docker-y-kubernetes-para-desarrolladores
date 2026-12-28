#!/bin/bash
# Comprueba los ficheros de Compose, los manifiestos, los overlays y
# el chart sin necesidad de un clúster. Pide Docker con Compose,
# kubectl y Helm; kubeconform, que valida contra los esquemas de
# Kubernetes 1.37, corre en un contenedor y los descarga de internet.
# HTTPRoute, ImageValidatingPolicy y las definiciones de Contour no
# tienen esquema ahí: las cuenta como «Skipped».
set -euo pipefail
cd "$(dirname "$0")"

validar() {
  docker run --rm -i ghcr.io/yannh/kubeconform:v0.8.0 \
    -strict -summary -ignore-missing-schemas \
    -kubernetes-version 1.37.0 -
}

echo "== Compose"
export DB_PASSWORD=secreto
for f in capitulo-04/pasos/*/compose.yaml ejemplos/catalogo/compose.yaml; do
  docker compose -f "$f" config --quiet
  echo "$f"
done

echo "== Manifiestos"
find capitulo-* ejemplos -name '*.yaml' \
  -not -path '*/target/*' -not -path '*/.github/*' \
  -not -path '*/chart/*' -not -path '*/entornos/*' \
  -not -name 'compose.yaml' -not -name 'kind*.yaml' \
  -not -name 'kustomization.yaml' | sort | while read -r f; do
  echo "---"
  cat "$f"
done | validar

echo "== Kustomize"
for entorno in dev pro; do
  kubectl kustomize "ejemplos/catalogo/entornos/$entorno" | validar
done

echo "== Helm"
helm lint ejemplos/catalogo/chart
for entorno in dev pro; do
  helm template catalogo ejemplos/catalogo/chart \
    -f "ejemplos/catalogo/chart/values-$entorno.yaml" | validar
done
