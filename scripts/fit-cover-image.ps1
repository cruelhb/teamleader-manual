# 생성한 그림을 홈 카드 대표 이미지 규격으로 맞춥니다.
#
#   - 가운데를 기준으로 가로 4 : 세로 3 으로 자르고
#   - 1200 x 900px 로 줄인 뒤
#   - 300KB 이하가 될 때까지 화질을 낮춰 jpg 로 저장합니다.
#   - 투명한 부분은 흰색으로 채웁니다.
#
# 사용 예 (프로젝트 폴더에서):
#
#   powershell -ExecutionPolicy Bypass -File scripts\fit-cover-image.ps1 -Source "C:\...\생성한그림.png" -Name 경조사
#
# 결과: public\img\covers\경조사.jpg
# 원본은 png·jpg·bmp 를 받습니다(webp 는 Windows 기본 기능으로 못 읽으니 png 로 받으세요).
# 이 파일은 UTF-8 BOM 으로 저장해야 합니다(없으면 Windows PowerShell 5.1 에서 한글이 깨집니다).

param(
    [Parameter(Mandatory = $true)][string]$Source,
    [Parameter(Mandatory = $true)][string]$Name,
    [int]$Width = 1200,
    [int]$Height = 900,
    [int]$MaxKB = 300,
    [string]$OutDir
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$root = Split-Path -Parent $PSScriptRoot
if (-not $OutDir) { $OutDir = Join-Path $root 'public\img\covers' }

if (-not (Test-Path -LiteralPath $Source)) { throw "원본 파일이 없습니다: $Source" }
if ($Name -match '[\\/:*?"<>|\s.]') { throw "Name 에는 공백·마침표·특수문자 없이 파일 이름만 쓰세요 (예: 경조사): $Name" }

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$outPath = Join-Path $OutDir ($Name + '.jpg')

$src = [System.Drawing.Image]::FromFile((Resolve-Path -LiteralPath $Source).Path)
try {
    # 가운데 기준으로 목표 비율만큼 잘라낼 영역
    $targetRatio = $Width / $Height
    $srcRatio = $src.Width / $src.Height
    if ($srcRatio -gt $targetRatio) {
        $cropH = $src.Height
        $cropW = [int][math]::Round($cropH * $targetRatio)
        $cropX = [int][math]::Floor(($src.Width - $cropW) / 2)
        $cropY = 0
    } else {
        $cropW = $src.Width
        $cropH = [int][math]::Round($cropW / $targetRatio)
        $cropX = 0
        $cropY = [int][math]::Floor(($src.Height - $cropH) / 2)
    }

    if ($cropW -lt $Width -or $cropH -lt $Height) {
        Write-Warning "원본이 작아서 확대합니다($cropW x $cropH -> $Width x $Height). 흐려 보이면 더 큰 그림으로 다시 만드세요."
    }

    $bmp = New-Object System.Drawing.Bitmap $Width, $Height
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    try {
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
        $g.CompositingQuality = [System.Drawing.Drawing2D.CompositingQuality]::HighQuality
        $g.Clear([System.Drawing.Color]::White)

        # 가장자리에 회색 테두리가 끼지 않게
        $attr = New-Object System.Drawing.Imaging.ImageAttributes
        $attr.SetWrapMode([System.Drawing.Drawing2D.WrapMode]::TileFlipXY)
        $dest = New-Object System.Drawing.Rectangle 0, 0, $Width, $Height
        $g.DrawImage($src, $dest, $cropX, $cropY, $cropW, $cropH, [System.Drawing.GraphicsUnit]::Pixel, $attr)
    } finally {
        $g.Dispose()
    }

    $jpeg = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
    $bytes = $null
    $quality = 0
    foreach ($q in 90, 85, 80, 75, 70, 65, 60) {
        $params = New-Object System.Drawing.Imaging.EncoderParameters 1
        $params.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), ([long]$q)
        $ms = New-Object System.IO.MemoryStream
        $bmp.Save($ms, $jpeg, $params)
        $bytes = $ms.ToArray()
        $ms.Dispose()
        $quality = $q
        if ($bytes.Length -le $MaxKB * 1024) { break }
    }
    $bmp.Dispose()

    [System.IO.File]::WriteAllBytes($outPath, $bytes)
    $kb = [math]::Round($bytes.Length / 1024)
    if ($bytes.Length -gt $MaxKB * 1024) {
        Write-Warning "화질을 60까지 낮춰도 ${kb}KB 입니다. 무늬가 덜 복잡한 그림으로 다시 만드는 것이 좋습니다."
    }

    Write-Output "저장: $outPath"
    Write-Output "크기: $Width x $Height, ${kb}KB (화질 $quality)"
    Write-Output "문서에 쓸 줄: cover: /img/covers/$Name.jpg"
} finally {
    $src.Dispose()
}
