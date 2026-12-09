# 📜 AGENTS.md — Guía para agentes y personas nuevas

> **Si sos un agente IA**: guiá a la persona para bajar sus datos de salud de
> forma segura. Seguí estos pasos.
>
> **Si sos una persona nueva**: este archivo te explica todo.

---

## 🎯 Qué es este proyecto

Baja datos de salud de **Google Health API** (ex-Fitbit) a **JSON local**.
Solo descarga: sin servidor, sin Docker.

- Datos → `data/descargas_google_health/` (gitignored, nunca se sube)
- Credenciales → `.secrets/` (gitignored, fuera del repo)

---

## 🧩 Skill del proyecto (para agentes OpenCode)

Este repo trae una **skill genérica** en `.opencode/skills/fitbit-health/SKILL.md`
con el runbook completo: setup OAuth, auth, sync y troubleshooting.

Cargala con el tool `skill`:

```json
{ "id": "fitbit-health" }
```

Si tu agente no soporta skills, **leé ese archivo directamente**.

---

## 🔐 Reglas (OBLIGATORIAS)

1. **Secretos**: siempre en `.secrets/` (que está en `../.secrets/`, hermano del proyecto). NUNCA dentro del repo.
2. **NUNCA commitar** secretos — `.gitignore` ya los excluye. Verificá antes de cada commit.
3. **NUNCA compartir** credenciales por chat/email.
4. **Datos de salud**: personales, se quedan locales. NUNCA subirlos a GitHub.
5. **heart-rate**: nunca se baja por defecto (son ~160 MB de muestras de 1 s). Solo con `--with-heart-rate` o `--only heart-rate`.
6. **Commits**: en español, mensaje claro. Revisá `git status` antes de commitear.

---

## 🆕 Setup para persona nueva

### Paso 1 — Requisitos
```
Python 3.12  →  https://www.python.org/downloads/
git          →  https://git-scm.com/downloads
```
Verificar: `python --version` y `git --version`

### Paso 2 — Dependencias
```powershell
cd "C:\Users\<TU-USUARIO>\Desktop\projects\fitbit-personal"
pip install -r requirements.txt
```

### Paso 3 — Obtener el `client_secret.json` (OAuth de Google)

La persona necesita su **propio** cliente OAuth de Google Cloud:

1. Ir a https://console.cloud.google.com (con su cuenta Google)
2. **Crear proyecto** (o usar uno existente)
3. **APIs & Services → Library** → buscar **"Google Health API"** → **Enable**
4. **APIs & Services → OAuth consent screen**:
   - User type: **External** → Create
   - App name + email de soporte → Next
   - **Test users → Add users** → el email de su cuenta Google → Save
5. **APIs & Services → Credentials → + CREATE CREDENTIALS → OAuth client ID**
   - Application type: **Desktop application**
   - Create → **Download JSON**
6. Renombrar el archivo a **`client_secret.json`**
7. Ponerlo en **`C:\Users\<TU-USUARIO>\Desktop\projects\.secrets\`**

> ⚠️ Si la API dice "not onboarding new projects", el acceso está restringido.
> Reintentar más tarde. Ver `docs/GOOGLE_HEALTH_API_PASO_A_PASO.md`.

### Paso 4 — Autorizar (una sola vez)
```powershell
.\run auth            # o: python scripts/authorize_google_health.py
```
- Se abre el navegador → iniciar sesión → **Allow**
- Se genera `token.json` en `.secrets/`
- ⚠️ **Dura 7 días** en modo Testing. Si falla con `invalid_grant`, volvé a correrlo.

### Paso 5 — Bajar datos
```powershell
.\run sync            # o: python scripts/check_and_download.py
```

> `heart-rate` (muestras crudas de 1 s, ~160 MB) **se saltea siempre** salvo que
> pidas explícito `--with-heart-rate` o `--only heart-rate`. `--skip X` suma
> saltos, no desactiva el default.

---

## 📁 Estructura

```
fitbit-personal/
├── src/               → cliente REST (api.py) + rutas (paths.py) + helpers
├── scripts/           → authorize_google_health.py, check_and_download.py
├── legacy/            → backfill desde export JSON (fallback) — NO usar en el día a día
├── data/              → datos descargados (GITIGNORED)
├── docs/              → setup de Google Health API
├── run.ps1 / run.cmd  → atajos (auth/test/sync)
├── README.md          → punto de entrada
├── AGENTS.md          → este archivo
├── .gitignore         → protege secretos y datos
└── requirements.txt   → dependencias
```

## 🧰 Comandos rápidos (`run.ps1` / `run.cmd`)

```powershell
.\run auth     # re-autorizar (token 7 días)
.\run test     # validar credencial + API (no descarga)
.\run sync     # bajar datos (sin heart-rate)
```

Args extra: `.\run sync --since 2026-10-01`

> Si Windows bloquea el `.ps1` (ExecutionPolicy), usá `.\run.cmd` — mismo comando.

---

## 🔧 Solución de problemas

| Error | Solución |
|---|---|
| `No existe client_secret.json` | Seguí el Paso 3 (OAuth) |
| `redirect_uri_mismatch` | El cliente debe ser **Desktop application** |
| `403 PERMISSION_DENIED` | Onboarding cerrado — reintentar después |
| `404` | Habilitar "Google Health API" en Library |
| `invalid_grant` / token expirado | El token dura **7 días** en modo Testing. Re-ejecutar `.\run auth` |
| `ModuleNotFoundError: src` | Correr desde la carpeta del proyecto: `cd fitbit-personal` |

---

## 🚨 Nunca

- Nunca subir credenciales ni datos de salud a git
- Nunca ejecutar scripts que expongan secretos por consola
- Nunca borrar `.secrets/` sin confirmación
- Nunca commitar sin revisar `git status`
