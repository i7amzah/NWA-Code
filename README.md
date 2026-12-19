# NWA-Code
NWA CODE — A strategic word game inspired by Codenames. Think smart, connect clues, and lead your team to victory.


## Online multiplayer

The game uses the isolated `nwa_code_rooms` table and the `nwa-code` Supabase Edge Function. Players join from separate devices with a five-character room code. The function validates player tokens and game actions; the secret board key is returned only to team captains.

Live page: https://i7amzah.github.io/NWA-Code/codenames.html
