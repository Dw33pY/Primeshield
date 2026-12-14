# ============================================================
# PRIMESHIELD SOLUTIONS LIMITED - Backup Image Downloader
# ============================================================
# This script is a FALLBACK. The /images/ folder in this repo
# ALREADY contains all the local image files you need.
#
# Use this script ONLY if:
#   1. The local images/ folder is missing or corrupted, AND
#   2. You want to re-download originals from the old CDN URLs.
#
# Otherwise, just push the repo to GitHub as-is — the images
# folder is ready.
#
# HOW TO RUN (in PowerShell, from the repo root):
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#   .\download-images.ps1
# ============================================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  PRIMESHIELD Image Downloader (FALLBACK)" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NOTE: Your /images/ folder already contains local copies." -ForegroundColor Yellow
Write-Host "This script will OVERWRITE them with CDN originals." -ForegroundColor Yellow
$confirm = Read-Host "Continue? (y/N)"
if ($confirm -ne 'y' -and $confirm -ne 'Y') {
    Write-Host "Aborted. No changes made." -ForegroundColor Green
    exit
}

# Create folder structure
$folders = @("images", "images\clients")
foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder -Force | Out-Null
        Write-Host "Created folder: $folder" -ForegroundColor Green
    }
}

# Define all images: URL => Destination path
$images = @{
    # Brand Assets
    "https://z-cdn-media.chatglm.cn/files/4d3227b3-9ad8-48a9-9885-2c7c50b06bab.jpg?auth_key=1885322966-dc9cd47e370d49a79ee0f4f8f7e1ad4b-0-d2d73f88b18867a713cd3b4ae3629c1a" = "images\favicon.jpg"
    "https://z-cdn-media.chatglm.cn/files/4aa528f0-495d-4784-a8ce-c342f76dec4e.png?auth_key=1884982056-0036c571ee5a45f1b0bd9452c0daad18-0-1e6d1760ae8c9f18ab5633c75b3228de" = "images\logo-icon.png"
    "https://z-cdn-media.chatglm.cn/files/06e0e7bf-a213-4d14-9efb-56c130f2bfb4.png?auth_key=1884983479-96b729a5f4124292a4d1c5295feee06a-0-da30d6bf9c4e0627a43f93f50527bebc" = "images\logo.png"
    "https://z-cdn-media.chatglm.cn/files/a2ce501a-de32-4dfd-b026-e4ffe962ef0d.jpg?auth_key=1884985555-2c94ab7625b246d2b9666e52f149e477-0-668f7f73bc809502fd0adba67742b9cd" = "images\logo-footer.png"
    "https://z-cdn-media.chatglm.cn/files/2bcb5250-04c2-4209-958d-636ce5edb107.png?auth_key=1884984408-a4adb0069e404155bd15cdfddf7f75dd-0-5c73d7ea2fbc28917d5399b7de7eed78" = "images\hero-shield-logo.png"

    # Hero Backgrounds
    "https://z-cdn-media.chatglm.cn/files/40dfbdb2-5021-4be5-8160-13a8cd0199f5.jpg?auth_key=1892760994-068b23269da942ae9bf5c95633e52ec5-0-5eeaa01c3e351e768dba0251553970f8" = "images\hero-guards-lineup.jpg"
    "https://z-cdn-media.chatglm.cn/files/d6fc63f6-f927-4060-9525-4948b5688418.jpg?auth_key=1892760994-5082e2bcfe8f4fd59b57d2f8440002b7-0-30aea3a7c38612618a06cb9cc53074da" = "images\about-hero-construction-guard.jpg"
    "https://z-cdn-media.chatglm.cn/files/e43ca4c0-3639-421f-842a-ea3ef4ee4f33.jpg?auth_key=1892760994-6f587eb1eafb49b7bf08991ce638d9ff-0-9c4f186bb7589fafa08ec95a7e363202" = "images\services-hero-walkie-guard.jpg"
    "https://z-cdn-media.chatglm.cn/files/3de13320-2179-4619-a3eb-9434094d3bda.jpg?auth_key=1892760994-0c52f38fa0634c11b474a7e374fa864f-0-d4f771ac5e6bc42f7e289829b110a87d" = "images\contact-hero-control-room.jpg"

    # Homepage Content
    "https://z-cdn-media.chatglm.cn/files/17324409-6683-4272-a1bc-85cac535700c.jpg?auth_key=1892438240-325f09817bfc4d53957911f1c18482cf-0-437478e50973f48d1002a0341d965db7" = "images\why-choose-saluting-guards.jpg"

    # About Page
    "https://z-cdn-media.chatglm.cn/files/6d96a60e-5d8d-4b39-ba36-f13ce7b15d2c.jpg?auth_key=1892438240-b960cde39cbf4b40a7453e2de4d89e67-0-8c9371edc2c74e3d971f992bfb8f65d5" = "images\team-guards-meeting.jpg"

    # Services Page
    "https://z-cdn-media.chatglm.cn/files/acf61e00-692e-4f61-aa8d-cb00326f7d23.jpg?auth_key=1892438240-7b89a98f15aa4a01b370f4c57e52fe76-0-61a4d7e5aef3a57890a78e3970f3970c" = "images\service-01-guarding.jpg"
    "https://z-cdn-media.chatglm.cn/files/32d6155c-dda6-4e30-8e84-a54c07b49e20.jpg?auth_key=1892438240-3c98dbad40a04d71ab6194fe8e817bce-0-3cee3683b01ef3cb9a2f2bbfda39bb3b" = "images\service-02-cctv-installation.jpg"
    "https://z-cdn-media.chatglm.cn/files/857ee09e-57bd-4889-9d6c-01a073535f38.jpg?auth_key=1892438240-6eac58930f604a7f9ed2db076fe7bf54-0-cdb2d4f5d23b187ed5ff10dd6b89b9a7" = "images\service-03-alarm-monitoring.jpg"
    "https://z-cdn-media.chatglm.cn/files/8ada0d84-0cca-4517-b6eb-18d63d698c36.jpg?auth_key=1892438240-c43b2cb08c2a4af49a5d609fddb97524-0-a2728c84c577e37be854a6b25f5e4b5a" = "images\service-04-risk-assessment.jpg"
    "https://z-cdn-media.chatglm.cn/files/2ad5b0ff-97df-4050-ac8d-7d390147ac06.jpg?auth_key=1892438240-56aca0510c864f17897ffa89072a223e-0-5762acc244c7d6377320c8e45e96252d" = "images\service-05-consultancy.jpg"
    "https://z-cdn-media.chatglm.cn/files/cd9bfddb-9151-4d65-bf66-10eb8111aaf1.jpg?auth_key=1892438240-736d03eac3fa4861beb082efb9c42623-0-8e2e617ce35f3329878a7ff3e06ab07f" = "images\service-06-access-control.jpg"
    "https://z-cdn-media.chatglm.cn/files/6a1b5319-fc58-403d-9c9d-2d55883ddb89.jpg?auth_key=1892438240-c727e47ca2a5467a93265419c3ad4c74-0-fe96f9717458d1045957686cac0c70cc" = "images\service-07-electric-fence.jpg"

    # Contact Page
    "https://z-cdn-media.chatglm.cn/files/82a42a9b-ea26-4755-95ad-b52ac0f0cd1d.jpg?auth_key=1892438240-7c175f62fa3e49ab9ebbce5e3cfabdf3-0-261aced8240e0e8b7722aec17f66a5da" = "images\contact-walkie-guard.jpg"

    # Client Logos
    "https://z-cdn-media.chatglm.cn/files/a6c4f8ed-0758-4657-b50f-39c74edf585b.png?auth_key=1885168076-aaaf296921224e06be0ac18e275409be-0-92f265b1a86ceb9a5429bb595aba9bde" = "images\clients\rexbridge.png"
    "https://z-cdn-media.chatglm.cn/files/6b01bf58-81de-425e-b769-f97a438a9116.png?auth_key=1885168076-e4067101253640cfbfaa34fd17c0d55d-0-e77ed2891ce68d7462c8f82990e67c13" = "images\clients\wavemark.png"
    "https://z-cdn-media.chatglm.cn/files/a4054cce-815d-4462-a66c-42edff4a511f.png?auth_key=1885168076-b24097acba424747980361bf27de68c6-0-cbd149274b546cb3c8ee4a5dfdf8af63" = "images\clients\go-hard.png"
    "https://z-cdn-media.chatglm.cn/files/e2644329-e3f1-43b6-8fb3-90e4fe7c5b68.png?auth_key=1885168076-cd289c8652424576bd5dd7a4a53b8ca1-0-266435f89aebd4d247a333c818dcdfd1" = "images\clients\baraka-earth-movers.png"
    "https://z-cdn-media.chatglm.cn/files/97fd9277-4448-4f20-8be4-f26da82a7f31.png?auth_key=1885168076-1ea791b633824d918761440e3bdfeb91-0-18b7946267803bc8276f409dbbd86acd" = "images\clients\glea.png"
    "https://z-cdn-media.chatglm.cn/files/c7fd3747-64d7-40d1-a8fb-c5feb953a30e.png?auth_key=1885321282-138a21544ff94007a07a27f9048757f4-0-64cf74381c580a6d5340cb834f70d2f1" = "images\clients\nyali-links.png"
    "https://z-cdn-media.chatglm.cn/files/49673ffa-f6ce-4de6-bec7-cb262344add8.png?auth_key=1885340868-0541907a593a4a6488fcca06a4f8e03a-0-272b53b300459ac0e0591c453635652f" = "images\clients\cjs.png"
    "https://z-cdn-media.chatglm.cn/files/d6d8c5ff-45b5-4d49-8501-7f05849ed2e1.png?auth_key=1885565083-31cff7b68f744eafb6c412c5c220cb21-0-c66ba5a762d10e1d39e464b80b78563e" = "images\clients\tidy-bins.png"
}

# Download each image
$success = 0
$failed = 0

foreach ($url in $images.Keys) {
    $dest = $images[$url]
    try {
        Write-Host "Downloading: $dest" -ForegroundColor Yellow
        Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing -TimeoutSec 30
        Write-Host "  OK" -ForegroundColor Green
        $success++
    }
    catch {
        Write-Host "  FAILED: $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
}

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  Download Complete!" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "Success: $success" -ForegroundColor Green
Write-Host "Failed:  $failed" -ForegroundColor $(if ($failed -gt 0) { 'Red' } else { 'Gray' })
Write-Host ""
Write-Host "NOTE: The og-image.jpg and favicon.jpg were custom-generated" -ForegroundColor Yellow
Write-Host "and are NOT in this download. If they are missing, regenerate" -ForegroundColor Yellow
Write-Host "them from the logo PNGs, or keep the existing local copies." -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"
