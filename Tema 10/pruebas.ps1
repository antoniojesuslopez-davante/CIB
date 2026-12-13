$casos = @("visitante portal/","visitante portal/caja","visitante cartelera/","visitante caja/","empleado caja/","empleado cartelera/")
foreach ($caso in $casos) {
    $origen,$ruta = $caso.Split(" ")
    Write-Output "=== $origen -> $ruta ==="
    docker compose exec -T $origen wget -S -T 3 -O - "http://$ruta" 2>&1 | ForEach-Object { "$_" }
}
