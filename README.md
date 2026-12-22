# api-demo

Microservicio de ejemplo (Node.js + Express) que consume la CI centralizada de
[`ci-central`](https://github.com/maltamiranda-strix/ci-central).

- `src/`: API (`/health`, `/version`). `test/`: tests con `node --test`.
- `Dockerfile`: multi-stage (build con tests y `npm prune` / runtime mínimo, usuario no root).
- `.github/workflows/ci.yml`: sin pasos de build. Solo `concurrency`, `uses:` al workflow central y el job `despliegue-simulado`.

## Pipeline

1. `ci` (workflow reutilizable): tests, build local, Trivy (bloquea CRITICAL), publicación en GHCR con tag `sha-<commit>` y attestation de procedencia. En pull requests se escanea pero no se publica.
2. `despliegue-simulado`: usa el environment `production`, que exige aprobación manual de un revisor y solo acepta despliegues desde `main`, antes de imprimir "Iniciando despliegue hacia Producción".

## Demostración del gatekeeper (Fase 3)

Un commit que cambia la base de runtime a `node:14.0.0-alpine` hace fallar el run en el paso de Trivy y no publica la imagen. Ver ese run en la pestaña Actions. Un commit posterior restaura la base segura.

## Documentación

Arquitectura, decisiones de diseño, evidencias y referencias: [ci-central/docs/arquitectura-ci-centralizada.pdf](https://github.com/maltamiranda-strix/ci-central/blob/main/docs/arquitectura-ci-centralizada.pdf).
