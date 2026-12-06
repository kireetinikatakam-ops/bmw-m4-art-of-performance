# BMW M4 Competition — The Art of Performance

A cinematic, scroll-driven 3D showcase of the BMW M4 Competition. A real GLB model, a scroll-controlled camera, a full 360° turntable and a live configurator, built with React, Three.js and GSAP.

![React](https://img.shields.io/badge/React-18-61dafb?logo=react&logoColor=white)
![Three.js](https://img.shields.io/badge/Three.js-0.169-000?logo=three.js&logoColor=white)
![GSAP](https://img.shields.io/badge/GSAP-ScrollTrigger-88ce02)
![Vite](https://img.shields.io/badge/Vite-5-646cff?logo=vite&logoColor=white)
![Tailwind](https://img.shields.io/badge/Tailwind-3-38bdf8?logo=tailwindcss&logoColor=white)
![License](https://img.shields.io/badge/code-MIT-blue)

**Live demo:** https://index-standalone-pink.vercel.app/

<!-- Add a screenshot or GIF of the live site here: docs/preview.png -->

> Independent portfolio project. Not affiliated with or endorsed by BMW AG. BMW and M4 are trademarks of BMW AG.

## Quick start

```bash
git clone https://github.com/YOUR-USERNAME/bmw-m4-art-of-performance.git
cd bmw-m4-art-of-performance
npm install        # also copies the Draco decoder to public/draco/
# add your licensed model, see "3D model" below
npm run dev        # http://localhost:5173
```

Requires Node 18 or newer. Other scripts: `npm run build` (output in `dist/`) and `npm run preview`.

## 3D model

**The 3D model is not included in this repository.** It is a third-party asset under the Sketchfab Standard licence, which does not allow redistributing the file.

1. Get the model: ["2024 BMW M4 Coupe Competition" by KOElkastasbers](https://sketchfab.com/3d-models/2024-bmw-m4-coupe-competition-a1ddd0f09bce44dbae1b1c9e0e18dda5). Download the glTF/GLB and accept its licence.
2. Save it as `public/models/bmw-m4.glb`.
3. Run `npm run dev`.

The site was tuned for that exact file (part names, scale, orientation). `public/models/README.md` lists what the site does to it at load time. A different model will need changes in `src/three/m4Setup.js` and `src/three/keyframes.js`.

Without the file the page shows a clear error. It deliberately has no stand-in car.

## Features

- **The real model, intact:** geometry, real-world scale, textures and materials come from your GLB. Duplicate configurator options are removed at load time so they don't flicker; see `public/models/README.md` for exactly what.
- **Studio lighting:** a local light-box environment gives the long softbox reflections on the paint. Electric-blue rim lights, a soft contact shadow, ACES tone mapping and fog are added. No HDR download.
- **Scroll-driven camera (GSAP ScrollTrigger):** hero → grille → headlights → side → a **full 360° turntable spin** → rear → performance → **inside the real cabin** → engine (the **bonnet opens**) → brakes → aero → exhaust → finale. Scrolling up plays it all in reverse.
- **Interactive 360°:** "Open 360° view" hands the camera to OrbitControls (drag to orbit, scroll or pinch to zoom, Esc to exit). The finale also has drag-to-rotate.
- **Live configurator:** paint (including the model's original paint), the model's own caliper colours, and a lights on/off switch.
- **Labels on real parts:** callouts are anchored to measured points on this model (grille, DRL, side skirt, exhaust, steering wheel, Curved Display, seats, S58 engine, caliper).

## How the scroll camera works

```
scroll ──► GSAP ScrollTrigger (scrubbed) ──► cameraState {pos, target, carRot, hood, fov, light}
                                                   │  (plain object, no React re-renders)
                                                   ▼
                                     R3F useFrame ──► camera, turntable and bonnet damped towards it
```

- `src/three/keyframes.js`: one keyframe per scroll block, plus the label anchors (metres, car space).
- `src/hooks/useScrollDirector.js`: ties each keyframe to the DOM block with the same `id`.
- To add a stop, add a block with a new `id` and a keyframe with that `id`.

## Project structure

```
public/models/bmw-m4.glb      the supplied model (Draco + WebP)
scripts/copy-draco.mjs        copies three's Draco decoder to public/draco/
src/
  three/Scene.jsx             Canvas, light-box environment, lights, floor, labels, 360° controls
  three/CarModel.jsx          loads the GLB, applies paint / calipers / lights / bonnet, turntable rig
  three/m4Setup.js            variant filtering + material controls for this model (plain three.js)
  three/keyframes.js          camera path and label anchors
  hooks/useScrollDirector.js  scroll → camera
  components/                 Nav, Hero, Exterior, Performance, Interior, Engineering, Finale,
                              Viewer360, ExperienceModal, CarOptions, Loader, ModelCredit
  data/specs.js               copy, verified specifications, paint and caliper options
```

## Performance

- The GLB is already compressed (2.5 MB). Decoding uses a local Draco decoder with WebAssembly.
- Static parts have `matrixAutoUpdate = false`. Only the turntable and the bonnet hinge update each frame.
- The environment map renders once. The contact shadow bakes over the first 60 frames and then stops.
- `dpr` is capped at 1.75, and `AdaptiveDpr` lowers resolution if the frame rate drops.
- Three.js, R3F and GSAP ship in separate cacheable chunks.
- `prefers-reduced-motion` disables entrance animations and scrub easing.

## Specifications used

One variant only: **BMW M4 Competition Coupé with M xDrive (G82 LCI, 2025+)**. S58 3.0 L inline-6, 390 kW / 530 hp, 650 Nm, 0–100 km/h in 3.5 s, 250 km/h limited (290 km/h with M Driver's Package). Source: BMW Group PressClub.

## Deploy to Vercel

The live demo runs on Vercel. Either import the repo (framework preset: Vite, build `npm run build`, output `dist`) or deploy the single-file `index-standalone.html`, which has the model embedded and needs no extra files. Add `public/models/bmw-m4.glb` before building, since it is not in the repo.

## Deploy to Netlify

`netlify.toml` is included: build command `npm run build`, publish directory `dist`. Connect the repo, or run `npm run build` and drag `dist/` into Netlify. Remember to add `public/models/bmw-m4.glb` before building, since it is not in the repo.

## Credits

- 3D model: "2024 BMW M4 Coupe Competition" by [KOElkastasbers](https://sketchfab.com/3d-models/2024-bmw-m4-coupe-competition-a1ddd0f09bce44dbae1b1c9e0e18dda5) on Sketchfab (Sketchfab Standard licence).
- Specifications: BMW Group PressClub.
- Libraries: React, Vite, Three.js, React Three Fiber, drei, GSAP, Tailwind CSS.
- Fonts: Inter and Space Grotesk (Google Fonts, SIL Open Font License).

## License

The source code is released under the [MIT License](LICENSE). This does not cover the 3D model, BMW trademarks or BMW-owned content, which belong to their respective owners.
