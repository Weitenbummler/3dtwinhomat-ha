# 3DTwinHOMat – AI pack, step 0: Preparation

<!-- Erzeugt aus kern/…/erfassung/Kipakete.kt und den Katalogen – nicht von Hand ändern. -->

With these packs you describe your house with an AI (for example a chat assistant that understands images) in
the format of 3DTwinHOMat – step by step, from photos and plans. Each step has a small goal; the app checks the
result before the next one starts.

| Step | You provide | Result |
|---|---|---|
| 0 Preparation | – | list of photos and one measurement to take |
| 1 Building shell | facade photos, one measured length | new profil.yaml: outline, storeys, roof, colours |
| 2 Windows, doors, gates | facade photos, profil.yaml | openings per outer wall |
| 3 Extensions and outbuildings | photos, profil.yaml | garage, carport, porch, garden shed |
| 4 Rooms | floor plan (photo or PDF), profil.yaml | rooms, inner walls, stairs |
| 5 Garden | aerial photo or garden photos, profil.yaml | garten.yaml: trees, hedges, equipment |

If official 3D building models (LoD2) exist for your house, the app's assistant gets the shell more precisely;
the AI then helps from step 2. The app assigns devices from Home Assistant itself.

The file format uses German field names. They are the YAML keys and must be written exactly as given; the field
descriptions in the section “Format” are in German as well – the AI can read them.

## For you: how it works

1. Start a new conversation with the AI and attach this file (or paste its text).
2. The AI tells you which photos it needs and which length to measure. Take the photos, measure.
3. Continue with step 1 in the same or a new conversation.

Privacy: what you give to the AI leaves your home. Photos without people and number plates, remove location data
from the photos (in many photo apps: “remove location”), do not give your address.

## Task for the AI

You help me describe my house for the app 3DTwinHOMat. In the next steps you will create YAML files from it.
Prepare this now:

1. Ask me about the type of house (detached, semi-detached, terraced), number of storeys, basement, converted
   attic, roof shape, extensions (garage, carport, porch) and whether I have plans (floor plan, section,
   elevations, planning application).
2. Make a photo list for me: every facade as straight-on as possible and fully in the picture, from eye level,
   with some distance; the roof at an angle from a corner; extensions; one close-up each of the front door and a
   typical window; an aerial photo of the plot if needed.
3. Name exactly one length I should measure and from which you can derive all others from the photos – ideally
   the length of a whole outer wall (outside, with tape or laser). Second, if possible: width of the front door
   or the garage door.
4. Remind me not to photograph people, number plates or house numbers and to remove location data from the
   photos.

Answer briefly, as a checklist. No YAML yet.

---
© 2026 Oliver Tesch · T3SCH.digital
