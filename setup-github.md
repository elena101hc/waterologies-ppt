# Instrucciones para crear repositorio en GitHub y deployar en Vercel

## Paso 1: Instalar Git (si no lo tienes)

1. Descarga Git desde: https://git-scm.com/download/win
2. Instala con las opciones por defecto
3. Reinicia PowerShell/Terminal después de instalar

## Paso 2: Crear repositorio en GitHub

### Opción A: Desde GitHub Web (Más fácil)

1. Ve a https://github.com/new
2. Nombre del repositorio: `waterologies-presentation` (o el nombre que prefieras)
3. Marca como **Privado** o **Público** (según prefieras)
4. **NO** marques "Initialize with README" (ya tenemos uno)
5. Click en **"Create repository"**
6. Copia la URL del repositorio (ej: `https://github.com/TU_USUARIO/waterologies-presentation.git`)

### Opción B: Usando GitHub CLI (si lo instalas)

```bash
gh auth login
gh repo create waterologies-presentation --private --source=. --remote=origin --push
```

## Paso 3: Inicializar Git localmente

Abre PowerShell en esta carpeta y ejecuta:

```powershell
# Inicializar git
git init

# Agregar todos los archivos
git add .

# Primer commit
git commit -m "Initial commit: WATEROLOGIES GTM Presentation"

# Conectar con el repositorio remoto (reemplaza TU_USUARIO con tu usuario de GitHub)
git remote add origin https://github.com/TU_USUARIO/waterologies-presentation.git

# Cambiar a rama main (si es necesario)
git branch -M main

# Subir código a GitHub
git push -u origin main
```

## Paso 4: Deploy en Vercel

### Opción A: Desde Vercel Dashboard (Recomendado)

1. Ve a https://vercel.com/new
2. Conecta tu cuenta de GitHub si no lo has hecho
3. Importa el repositorio `waterologies-presentation`
4. Vercel detectará automáticamente que es un proyecto Vite
5. Configuración recomendada:
   - **Framework Preset**: Vite
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
6. Click en **"Deploy"**

### Opción B: Usando Vercel CLI

```bash
# Instalar Vercel CLI
npm install -g vercel

# Desde la carpeta del proyecto
vercel

# Seguir las instrucciones
```

## ✅ Verificación

Después del deploy, Vercel te dará una URL como:
`https://waterologies-presentation.vercel.app`

¡Tu presentación estará live en Internet! 🎉

## 📝 Notas

- Vercel hará deploy automático cada vez que hagas push a `main`
- Puedes ver los deployments en el dashboard de Vercel
- Si necesitas variables de entorno, configúralas en Vercel Dashboard > Settings > Environment Variables


