# Serveur local minimal pour Traço (aucune installation requise).
$Root = $PSScriptRoot
$Port = 8765
$types = @{
  '.html'='text/html; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.css'='text/css; charset=utf-8'
  '.png'='image/png'; '.pdf'='application/pdf'; '.json'='application/json'
}
$listener = New-Object Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
try { $listener.Start() } catch {
  Write-Host "Impossible de demarrer sur le port $Port (deja utilise ?). Traço est peut-etre deja ouvert : http://localhost:$Port/"
  Start-Process "http://localhost:$Port/"; exit
}
Write-Host "Traço tourne sur http://localhost:$Port/  -  ferme cette fenetre pour arreter."
Start-Process "http://localhost:$Port/"
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $rel = [uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath).TrimStart('/')
  if (-not $rel) { $rel = 'index.html' }
  $file = [IO.Path]::GetFullPath((Join-Path $Root ($rel -replace '/', '\')))
  if ($file.StartsWith($Root) -and (Test-Path $file -PathType Leaf)) {
    $bytes = [IO.File]::ReadAllBytes($file)
    $ext = [IO.Path]::GetExtension($file).ToLower()
    $ctx.Response.ContentType = $(if ($types[$ext]) { $types[$ext] } else { 'application/octet-stream' })
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  } else { $ctx.Response.StatusCode = 404 }
  $ctx.Response.Close()
}
