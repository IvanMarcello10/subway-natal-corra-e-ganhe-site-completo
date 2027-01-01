# setup-deploy.ps1
$ErrorActionPreference = "Stop"

Write-Host "==> Criando vercel.json..." -ForegroundColor Cyan
@'
{
  "cleanUrls": true,
  "trailingSlash": false,
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ],
  "headers": [
    {
      "source": "/images/(.*)",
      "headers": [
        { "key": "Cache-Control", "value": "public, max-age=31536000, immutable" }
      ]
    },
    {
      "source": "/css/(.*)",
      "headers": [
        { "key": "Cache-Control", "value": "public, max-age=31536000, immutable" }
      ]
    },
    {
      "source": "/(.*)",
      "headers": [
        { "key": "X-Content-Type-Options", "value": "nosniff" },
        { "key": "X-Frame-Options", "value": "SAMEORIGIN" }
      ]
    }
  ]
}
'@ | Set-Content -Path "vercel.json" -Encoding UTF8

Write-Host "==> Criando .gitignore..." -ForegroundColor Cyan
@'
node_modules/
.vercel/
.env
.env.local
.DS_Store
Thumbs.db
*.log
'@ | Set-Content -Path ".gitignore" -Encoding UTF8

Write-Host "==> Criando package.json (opcional)..." -ForegroundColor Cyan
@'
{
  "name": "subway-natal-corra-e-ganhe",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "deploy": "vercel --prod",
    "preview": "vercel"
  }
}
'@ | Set-Content -Path "package.json" -Encoding UTF8

Write-Host "==> Verificando estrutura..." -ForegroundColor Cyan
$required = @("index.html", "css", "images")
foreach ($item in $required) {
  if (Test-Path $item) {
    Write-Host "  OK  $item" -ForegroundColor Green
  } else {
    Write-Host "  FALTANDO  $item" -ForegroundColor Yellow
  }
}

Write-Host ""
Write-Host "Pronto! Agora rode:" -ForegroundColor Green
Write-Host "  npm i -g vercel   (se ainda nao tem)" -ForegroundColor White
Write-Host "  vercel login" -ForegroundColor White
Write-Host "  vercel --prod" -ForegroundColor White