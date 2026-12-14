# 3DTwinHOMat

Your house in 3D – with lights, windows, gates, temperatures and energy from Home Assistant.

[Deutsche Anleitung](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/3dtwinhomat/DOCS.de.md)

## Installation

1. Add the repository `https://github.com/Weitenbummler/3dtwinhomat-ha` under **Settings → Apps → App store → ⋮ →
   Repositories** (or use the button in the [README](https://github.com/Weitenbummler/3dtwinhomat-ha)).
2. Open **3DTwinHOMat** and select **Install**. Home Assistant builds the image on your device; this takes a few
   minutes.
3. Select **Start** and switch on “Show in sidebar”. **3D house** appears in the sidebar.

Requirements: Home Assistant OS or Supervised on aarch64 or amd64, and a browser with WebGL.

## First steps

1. Open **3D house**. On first start the app creates the **sample house**. It runs with demo values and already knows
   the connection `ha` to this Home Assistant – no access token is needed.
2. Under **House**, start the wizard to set up your own house (size, house type with floors and roof, rooms from your
   Home Assistant areas, plus windows and doors), or upload a house file. A photo or floor plan can be placed underneath to trace.
3. Under **Smart home**, open “Devices from Home Assistant”: the app suggests devices for each room. Accept the
   suggestions or assign entities by hand (source `ha`).
4. Under **Garden**, add trees, hedges and garden equipment.
5. Back in **View**: try **Energy**, **Levels**, **Heat map** and **More** (views, tour, values). The **Help** page in
   the app explains every area.

There is no separate login: whoever is signed in to Home Assistant is signed in here.

## Configuration

```yaml
andere_benutzer: bediener
```

### Option: `andere_benutzer`

Role of all Home Assistant users who are not administrators:

- `bediener` (default): may look at the house and switch lights that are released for switching in the house.
- `betrachter`: may only look.

Administrators and the owner of Home Assistant always manage the house (edit house and garden, users, settings).

### Network: port `8099/tcp`

Direct access for wall tablets with a device key (see below). Empty means off, which is the default. Without a
device key nobody gets in through this port.

## Roles

| User in Home Assistant | Role in 3DTwinHOMat |
|---|---|
| Administrator or owner | Manager (edit house, users, settings) |
| Everyone else | As set in `andere_benutzer`: operator (switch) or viewer (look only) |

Switching is only possible for lights released for it in the house. Ports, folders and network are managed by Home
Assistant; these settings stay locked in the app.

## The house on a dashboard

**Button (always works):** edit dashboard → *Add card* → **Button**, tap action *Navigate*, path as shown in the
address bar while **3D house** is open:

```yaml
type: button
name: 3D house
icon: mdi:home-city-outline
tap_action:
  action: navigate
  navigation_path: /app/<slug>_3dtwinhomat
```

**“Webpage” card (only the house):** the app shows the address under **Help → In the Home Assistant dashboard**
(`/api/hassio_ingress/<id>/einbettung`). For a view of its own use the view type **Panel (single card)**.

```yaml
type: iframe
url: /api/hassio_ingress/<id>/einbettung?profil=my_house
aspect_ratio: 75%
```

Address options: `profil=<id>` selects the house, `energie=1` opens the energy panel, `knoepfe=0` hides the buttons,
`blick=x,y,h,zx,zy,zh` sets the start view (camera and target in metres; the line “Blick” in the diagnosis, key D,
shows the current values).

## Wall tablets (for example Fully Kiosk Browser)

The dashboard stays as it is; only the card with the house loads directly from a port of the app.

1. **Settings → Apps → 3DTwinHOMat → Configuration → Network:** enter `8099` for “Direct access for wall tablets”,
   save and restart the app.
2. In the app open **Users → Devices**, enter a name (for example `walltablet`), choose the house and select **Create
   device**. The address `http://<home-assistant>:8099/einbettung?profil=<house>&geraet=…` is shown **only once**:
   copy it right away and treat it like a password.
3. Edit the dashboard → *Add card* → **Webpage** with this address.

The tablet only shows its house and changes nothing. A device can be removed at any time under **Users → Devices**.

## Data, backup and updates

Houses, settings and the database are stored in the app’s data folder and are part of every Home Assistant backup.
New versions appear as an update of the app. With “Auto update” Home Assistant installs them itself, at the earliest
one day after release and with a backup first.

## Known issues and limitations

- The “Webpage” card only works while the browser has an ingress session of Home Assistant. It is created when the
  app is opened from the sidebar and expires after a while; then the card shows “401: Unauthorized”. Open **3D
  house** once, or use the button.
- Home Assistant does not always let users without administrator rights into the app through the sidebar (“not
  reachable (Unauthorized)”). For wall tablets use the direct access above.
- The 3D view needs WebGL. On slow devices press Q to choose a lower quality.
- The interface is available in English and German.
- 3DTwinHOMat is still in development; the house file format may still change before version 1.0 (with automatic
  conversion).

## Support

Please open an issue on [GitHub](https://github.com/Weitenbummler/3dtwinhomat-ha/issues), in English or German, with
the versions of 3DTwinHOMat and Home Assistant, your browser and the app log. Never post access tokens or device
addresses.

## Licence

Free for private use, all rights reserved; details in
[LICENSE.md](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/LICENSE.md). Third-party components:
[THIRD-PARTY-NOTICES.md](https://github.com/Weitenbummler/3dtwinhomat-ha/blob/main/THIRD-PARTY-NOTICES.md).

---

A product of T3SCH.digital, owner Oliver&nbsp;Tesch. © 2026 Oliver Tesch · T3SCH.digital
