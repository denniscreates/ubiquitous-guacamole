# Deployment Checklist

## Files that MUST be committed to Git:

- ✅ `app/` directory (entire directory with all subdirectories)
- ✅ `components/` directory
- ✅ `lib/` directory
- ✅ `middleware.ts` (root level)
- ✅ `next.config.js`
- ✅ `package.json`
- ✅ `package-lock.json`
- ✅ `tsconfig.json`
- ✅ `vercel.json`
- ✅ `.gitignore`

## Verify before pushing to GitHub:

1. Check that `app/` directory exists and contains:
   - `layout.tsx`
   - `page.tsx`
   - `globals.css`
   - All subdirectories (admin, api, teacher, updates, etc.)

2. Run locally to verify:
   ```bash
   npm run build
   ```

3. Check git status to ensure all files are tracked:
   ```bash
   git status
   git add app/
   git add components/
   git add lib/
   git add middleware.ts
   git add next.config.js
   git add package.json
   git add package-lock.json
   git add tsconfig.json
   git add vercel.json
   git commit -m "Add all required files for deployment"
   git push
   ```

## Vercel Configuration:

- Root Directory: Should be `/` (project root)
- Framework Preset: Next.js
- Build Command: `npm run build`
- Output Directory: `.next` (auto-detected)

If Vercel still can't find the app directory:
1. Go to Vercel Dashboard → Project Settings → General
2. Check "Root Directory" - it should be empty or `/`
3. Redeploy the project
