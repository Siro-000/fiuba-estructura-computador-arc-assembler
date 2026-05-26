# Cómo subir esto a GitHub

> Mismo flujo que el TP de Análisis Numérico. Si ya lo hiciste antes te va a ser familiar.

---

## Paso 1 — Crear el repo en GitHub (web)

1. Andá a 👉 https://github.com/new
2. Llenalo así (atención al **nombre exacto**):
   - **Owner:** `Siro-000`
   - **Repository name:** `fiuba-estructura-computador-arc-assembler`
   - **Description:**
     ```
     ARC / SPARC assembler exercises for FIUBA's Estructura del Computador course (2023). Stack ops, two's-complement, macros, array manipulation.
     ```
   - **Public** ✅
   - ⚠️ **NO marques** "Add a README", "Add .gitignore" ni "Choose a license" — tiene que quedar vacío.
3. Hacé clic en **Create repository**.

---

## Paso 2 — Push desde PowerShell

Abrí **PowerShell** y pegá todo este bloque:

```powershell
cd "D:\FIUBA\2anio\EstructuraDelComputador\EjercisiosAssembler\fiuba-estructura-computador-arc-assembler"
if (Test-Path .git) { Remove-Item .git -Recurse -Force }
git init -b main
git config user.name "Siro Fatala"
git config user.email "sirofatala@gmail.com"
git add .
git commit -m "Initial commit - ARC/SPARC assembler exercises (FIUBA, 2023)"
git remote add origin https://github.com/Siro-000/fiuba-estructura-computador-arc-assembler.git
git push -u origin main
```

---

## Paso 3 — Verificar y agregar topics

1. Andá a 👉 https://github.com/Siro-000/fiuba-estructura-computador-arc-assembler
2. Hacé clic en el ⚙️ al lado de "About" y agregá topics:
   ```
   university-project, fiuba, uba, assembly, sparc, arc-assembler,
   computer-architecture, low-level, murdocca
   ```

---

## Paso 4 — Marcarlo en tu planilla de inventario

Agregá una fila en `project-inventory.xlsx`:

| Campo | Valor |
|---|---|
| Nombre | `fiuba-estructura-computador-arc-assembler` |
| Materia | Estructura del Computador |
| Año / Cuatri | 2023 |
| Tipo | Individual |
| Tecnologías | ARC/SPARC Assembly, C |
| Estado | Subido público |
| Calidad | (vos decidís) |
| Decisión | PUBLIC o PIN |
| URL | https://github.com/Siro-000/fiuba-estructura-computador-arc-assembler |

---

## Si algo falla

Mirá la sección "Si algo falla" en `UPLOAD-STEPS.md` del TP de Análisis Numérico — los errores comunes son los mismos (repo no creado, auth, remote ya existente).
