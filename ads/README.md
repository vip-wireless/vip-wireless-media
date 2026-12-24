# Ad assets (evergreen, no seasonal look)

| File | What it is |
|---|---|
| raw/vip_ad_screen_repair_v3.mp4 | 9.3s vertical 1080x1920 cinematic screen-repair b-roll: cracked screen → gloved hands seat a new screen on the open frame → phone lights up in hand. NO tools shown (owner 2026-12-23: tools looked wrong/artificial). No text, no logos. Light ambient sounds. AI-generated with Higgsfield (Seedance 2.6), cut from the first generation. |
| raw/vip_ad_screen_repair_v3_nosound.mp4 | Same clip, silent, for layering music, voice or customer review audio. |
| raw/vip_ad_screen_repair_v3_cover.jpg | Cover still (repaired phone in hand). |
| endcard/vip_endcard_1080x1920_3s.mp4 | 3s brand end card: VIP logo, "Call or walk in", 380-271-8085, address. Source: endcard/endcard.html. |

The b-roll is illustrative AI footage, not a real customer repair. When it runs on Instagram or Facebook, turn on the AI-generated label (isAiGenerated in Metricool).

## Ad 01 — "Cracked screen? Don't buy a new phone." (ads/ad01/, 2026-12-23)
Built from raw/vip_ad_screen_repair_v3.mp4 + endcard. Evergreen, Boost-ready.
| File | What it is |
|---|---|
| vip_ad01_cracked_screen_15min.mp4 | 12.3s version with on-screen text only, no voice (for pairing with customer review audio). |
| overlay.html / render_overlay.py | Text overlays (hook, ~15 min* + fine print, William F. review, free protector). |
(The ad01 voiceover versions were removed: the script said 8885 instead of 8085.)

## Ad 02 — energetic "Bring it to VIP Wireless" (ads/ad02/, 2026-12-23)
| File | What it is |
|---|---|
| vip_ad02_vip_wireless_15min_male.mp4 | 18.1s finished ad, energetic male AI voice (ElevenLabs v4 Turbo "Brooks"), upbeat music (ElevenLabs Music), sound effects, kinetic text. |
| vip_ad02_vip_wireless_15min_female.mp4 | 17.7s, same ad with energetic female voice ("Maya"). |
| overlay.html / render_overlay.py / build.sh | Animated text layer (times passed in the URL hash) and the build script: `./build.sh <male|female> l1b l2 l3 l3b l4 l5 n1 n2 n3 T`. |
| vo_male.mp3 / vo_female.mp3 / music19.mp3 | Raw voice and music. |

Script: "Cracked screen? Don't buy a new phone! / Bring it to VIP Wireless in Whitehall! / Most iPhone screens are fixed in about fifteen minutes, while you wait! / And every repair gets a FREE screen protector! / VIP Wireless! Call three, eight, zero… two, seven, one… eight, zero, eight, five!"
