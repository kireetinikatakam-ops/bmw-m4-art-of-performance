# Downloads every library the page uses into .\vendor so the site needs no CDN.
# Run once from this folder in PowerShell:  .\get-vendor.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$T = 'https://unpkg.com/three@0.169.0'
$files = [ordered]@{
  'vendor/tailwind/tailwind.js'                      = 'https://cdn.tailwindcss.com/3.4.16'
  'vendor/gsap/gsap.min.js'                          = 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js'
  'vendor/gsap/ScrollTrigger.min.js'                 = 'https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js'
  'vendor/three/three.module.js'                     = "$T/build/three.module.js"
  'vendor/three/addons/loaders/GLTFLoader.js'        = "$T/examples/jsm/loaders/GLTFLoader.js"
  'vendor/three/addons/loaders/DRACOLoader.js'       = "$T/examples/jsm/loaders/DRACOLoader.js"
  'vendor/three/addons/controls/OrbitControls.js'    = "$T/examples/jsm/controls/OrbitControls.js"
  'vendor/three/addons/utils/BufferGeometryUtils.js' = "$T/examples/jsm/utils/BufferGeometryUtils.js"
  'vendor/draco/draco_wasm_wrapper.js'               = "$T/examples/jsm/libs/draco/gltf/draco_wasm_wrapper.js"
  'vendor/draco/draco_decoder.wasm'                  = "$T/examples/jsm/libs/draco/gltf/draco_decoder.wasm"
  'vendor/draco/draco_decoder.js'                    = "$T/examples/jsm/libs/draco/gltf/draco_decoder.js"
}
foreach ($f in $files.GetEnumerator()) {
  New-Item -ItemType Directory -Force -Path (Split-Path $f.Key) | Out-Null
  Write-Host "-> $($f.Key)"
  Invoke-WebRequest -Uri $f.Value -OutFile $f.Key -UseBasicParsing
}
Write-Host 'Done. Deploy this whole folder to Netlify.'
