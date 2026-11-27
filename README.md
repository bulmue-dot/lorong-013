# LORONG 013
Indonesian browser horror escape. No paid assets, libraries, build steps, or server necessary. Play by opening index.html in a modern browser. Every run generates a new maze. Collect three fuses, then return to the starting door. The ghost activates after 12 seconds. Sound is synthesized locally; audio can be muted.

## Free deployment
Create a new **public** GitHub repository named `lorong-013`, upload index.html and .nojekyll to main (other files are optional), then Settings > Pages > Deploy from a branch > main > / (root) > Save. Wait for Pages to report the actual published URL. No custom domain or paid hosting required. Existing repositories are not modified.

## Optional Supabase
Create an isolated Free plan project (verify cost first). Run supabase.sql once in the SQL editor. Enable anonymous sign-ins in Authentication settings; configure CAPTCHA/rate limits before public use. The current anonymous sign-up UI is a prototype, not CAPTCHA-integrated, so leave cloud disabled on public deployment until abuse protection is configured. Add project URL and publishable key to CLOUD in index.html. Never use a secret/service-role key. The game works offline without Supabase; score sync uses anonymous authentication and own-row RLS. Local best score persists on device. No global leaderboard, anti-cheat, or cross-device accounts yet. Free Supabase projects may pause after inactivity.
