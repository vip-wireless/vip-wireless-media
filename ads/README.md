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

## Shared build kit (ads/)
`_ad_base.css`, `_ad_base.js` (text styles, confetti, end card), `_render_overlay.py`, `_assemble.sh` (overlay + voice + ducked music + SFX, loudness -14 LUFS), `_snap.py` (preview frames).

## Ad 03 — FREE PHONE (ads/ad03_free_phone/, 2026-12-23)
| File | What it is |
|---|---|
| vip_ad03_free_phone_male.mp4 / _female.mp4 | 18.4s finished ad, energetic male or female voice (female lines time-fitted to the same visuals), music, sound effects, confetti. Boost-ready. |
| free_phone_broll.mp4 | 10s clean footage: the approved free-phone hero image animated (slow push-in, light sweep) with Higgsfield. No text. |
| free_phone_hero_1080x1920.png | Hero image extended to vertical (start frame). |
Script: "Want a FREE phone? Yes, free! / At VIP Wireless in Whitehall, start a new activation and pay three months in advance… / and the phone is on us! / Want a different phone? Ask about financing with Acima. / VIP Wireless! Call 3-8-0, 2-7-1, 8-0-8-5!"
Financing is its own line, never in the FREE headline (the free phone isn't financed). No carrier, models, prices or end date.

## Ad 04 — Unlocked phones (ads/ad04_unlocked/, 2026-12-23)
| File | What it is |
|---|---|
| vip_ad04_unlocked_phones_male.mp4 / _female.mp4 | 19.8s finished ad, energetic male or female voice, music, sound effects. Boost-ready. |
| vip_inhand_iphones_polished.png | Owner's in-hand boxed iPhones photo (photo_06), polished with Higgsfield: sharper, vertical, clutter/price signs replaced by a blurred generic store background. |
| unlocked_broll.mp4 | 12s clean AI footage: unbranded phones on a display, unboxing, phone lights up (red wallpaper). No text. |
Script: "Need a new phone? We've got you! / VIP Wireless in Whitehall has iPhones and Androids, new and used! / Pay over time with lease-to-own financing through Acima. / Stock changes fast, so call and check what's in today! / VIP Wireless! Call 3-8-0, 2-7-1, 8-0-8-5!"

## Sound update (2026-12-23, owner: old background sounds were irritating)
- All ads now use `ads/_sfx/` (realistic effects generated with Higgsfield Mirelo SFX 2.0: crack, swoosh, pop, chime, confetti, tick, unbox), fewer and quieter, matched to what is on screen. The synthesized `_kit/sfx` set is no longer used in ads.
- New smoother music per ad: `music_smooth.mp3` (ElevenLabs Music), mixed lower and ducked under the voice.
- The phone number on every end card is all white (owner: don't make 8085 red).
- Female versions: `_warp.py` fits each female line to the male line timing so both share the same visuals.
