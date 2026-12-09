# 🏃 Google Health — descarga de datos (ex-Fitbit)

> Baja tus datos de salud de **Google Health API** a **JSON local**.
> Solo descarga: sin servidor, sin Docker.

**Empezá por acá.** Setup completo: [`AGENTS.md`](AGENTS.md).
Skill para agentes: [`.opencode/skills/fitbit-health/SKILL.md`](.opencode/skills/fitbit-health/SKILL.md).

---

## ⚡ Quickstart

```powershell
pip install -r requirements.txt

.\run auth     # 1) autorizar (abre el navegador, una sola vez)
.\run sync     # 2) bajar tus datos a data\descargas_google_health\
```

> El token dura **7 días** en modo Testing. Si falla con `invalid_grant`: `.\run auth`.

## 🧰 Comandos

```powershell
.\run auth     # re-autorizar
.\run test     # validar credencial + API (no descarga)
.\run sync     # bajar datos (sin heart-rate)
```

Args extra: `.\run sync --since 2026-10-01`

> `heart-rate` (muestras crudas de 1 s, ~160 MB) **se saltea siempre** salvo que
> pidas explícito `--with-heart-rate` o `--only heart-rate`.

> Si Windows bloquea el `.ps1` (ExecutionPolicy), usá `.\run.cmd`.

## 📦 Qué baja

Por defecto: `exercise`, `sleep`, `daily-resting-heart-rate`, `daily-vo2-max`,
`weight`, `steps`, `distance`, `total-calories`.

Los JSON quedan en `data\descargas_google_health\` (gitignored).

## 📁 Estructura

```
fitbit-personal/
├── src/          # cliente REST (api.py) + rutas (paths.py) + helpers
├── scripts/      # authorize_google_health.py, check_and_download.py
├── legacy/       # backfill desde export JSON — fallback
├── data/         # datos descargados (gitignored)
├── docs/         # setup de Google Health API
├── run.ps1       # atajos
├── AGENTS.md     # reglas + setup OAuth
└── .opencode/skills/fitbit-health/   # skill para agentes
```

## 🔐 Seguridad

- Secretos en `../.secrets/` (hermano del repo), **nunca** dentro.
- `data/` y `.secrets/` están **gitignored**: no se suben.
- Ver [`AGENTS.md`](AGENTS.md) para el setup OAuth completo.

## 🤝 Compartir con otras personas

El repo es **público**: <https://github.com/rendematteo/fitbit-api>

Cada persona lo clona y usa **su propio** proyecto de Google Cloud:

```powershell
git clone https://github.com/rendematteo/fitbit-api.git fitbit-personal
cd fitbit-personal
pip install -r requirements.txt

.\run auth     # usa SU client_secret.json en ..\.secrets\
.\run sync     # baja SUS datos
```

- Setup completo: [`AGENTS.md`](AGENTS.md).
- Agentes IA: skill [`.opencode/skills/fitbit-health/SKILL.md`](.opencode/skills/fitbit-health/SKILL.md).

> ⚠️ **Nunca** compartas tu `client_secret.json` ni tu `token.json`. Cada uno
> crea el suyo (5 min, ver `AGENTS.md` → Paso 3).
