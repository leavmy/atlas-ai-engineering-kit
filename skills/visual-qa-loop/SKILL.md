name
:
visual-qa-loop
description
:
Use this skill before delivering any frontend web page or UI change to run a dual-viewport desktop/mobile visual QA loop, or when generating promotional stills and short videos with Nano Banana 3 and Veo 3.1.
Visual QA Loop & Media Production
1. Dual-Viewport Frontend Visual QA (Windows-Native)

Never mark a frontend or UI task done without visually inspecting the rendered result.

Required Viewports:
Desktop: 1440x900
Mobile: 390x844
Inspection Tooling (Windows):
Use Antigravity's built-in Browser Subagent (or Playwright / Chrome DevTools MCP if configured) to open the rendered URL, resize to both viewports, and capture screenshots. (Do not rely on macOS-only ardia browse.)
Closed-Loop Iteration (v1 -> v3):
Capture v1 at 1440x900 and 390x844.
Audit for: horizontal overflow, broken grids/images, typography hierarchy, contrast, spacing consistency, and interactive state polish.
Score objectively (via gemini-decision-1 or an independent cold-eyes review) and iterate fixes through v2 -> v3 until the UI crosses >= 9/10 on both viewports.
2. Promotional Stills & Video Pipeline (Morph-Free)

When generating marketing stills and short promo reels:

Generate 1280x720 Hero Stills (gemini-nano-banana-3, thinkingLevel: "MEDIUM") using the 6-Part Cinematography Formula:
Camera & Lens (e.g., 80mm f/2.0 macro or 24mm tilt-shift)
Anchor Surface (stoneware, dark marble, cast-iron, linen)
Subject
Lighting & Kelvin (2400K–3200K)
Surfaces & Texture
Guardrails: zero text overlays, zero logos, zero morphing, 24fps filmic feel
Start-Frame-Locked Video (veo-3.1-fast, 8s, 16:9):
Pass the approved hero still (hero.png) as the locked start frame into Veo 3.1 to prevent subject morphing.
Fallback when GEMINI_API_KEY is unset:
Use Antigravity's built-in image-generator subagent for stills and inform the user that Veo 3.1 video generation requires a Google AI Studio GEMINI_API_KEY.
