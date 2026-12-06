#!/usr/bin/env bash
# Downloads every library the page uses into ./vendor so the site needs no CDN.
# Run once from this folder:  bash get-vendor.sh
set -euo pipefail
cd "$(dirname "$0")"
T=https://unpkg.com/three@0.169.0
get() { mkdir -p "$(dirname "$2")"; echo "→ $2"; curl -fsSL "$1" -o "$2"; }
get https://cdn.tailwindcss.com/3.4.16                                   vendor/tailwind/tailwind.js
get https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js          vendor/gsap/gsap.min.js
get https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/ScrollTrigger.min.js vendor/gsap/ScrollTrigger.min.js
get $T/build/three.module.js                         vendor/three/three.module.js
get $T/examples/jsm/loaders/GLTFLoader.js            vendor/three/addons/loaders/GLTFLoader.js
get $T/examples/jsm/loaders/DRACOLoader.js           vendor/three/addons/loaders/DRACOLoader.js
get $T/examples/jsm/controls/OrbitControls.js        vendor/three/addons/controls/OrbitControls.js
get $T/examples/jsm/utils/BufferGeometryUtils.js     vendor/three/addons/utils/BufferGeometryUtils.js
get $T/examples/jsm/libs/draco/gltf/draco_wasm_wrapper.js vendor/draco/draco_wasm_wrapper.js
get $T/examples/jsm/libs/draco/gltf/draco_decoder.wasm    vendor/draco/draco_decoder.wasm
get $T/examples/jsm/libs/draco/gltf/draco_decoder.js      vendor/draco/draco_decoder.js
echo "Done. Deploy this whole folder to Netlify."
