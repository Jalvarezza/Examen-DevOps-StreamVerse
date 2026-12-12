param(
    [int]$IntervalSeconds = 60,
    [int]$Iterations = 5
)

$ErrorActionPreference = "Stop"

for ($i = 1; $i -le $Iterations; $i++) {

    $raw = kubectl get deployment reproduccion-svc -n streamverse -o json

    if ($LASTEXITCODE -ne 0) {
        throw "Error al consultar Kubernetes"
    }

    $deployment = $raw | ConvertFrom-Json

    $desired = [int]$deployment.spec.replicas
    $available = [int]$deployment.status.availableReplicas
    $unavailable = [int]$deployment.status.unavailableReplicas

    $metrics = "MetricName=AvailableReplicas,Value=$available,Unit=Count",
               "MetricName=DesiredReplicas,Value=$desired,Unit=Count",
               "MetricName=UnavailableReplicas,Value=$unavailable,Unit=Count"

    aws cloudwatch put-metric-data `
        --namespace "StreamVerse/Kubernetes" `
        --metric-data $metrics `
        --region us-east-1 `
        --no-cli-pager

    if ($LASTEXITCODE -ne 0) {
        throw "Error al publicar metricas en CloudWatch"
    }

    Write-Host "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Metricas enviadas correctamente" -ForegroundColor Green
    Write-Host "Disponibles: $available | Deseadas: $desired | No disponibles: $unavailable"

    if ($i -lt $Iterations) {
        Start-Sleep -Seconds $IntervalSeconds
    }
}
