# Fusion Kirana Store — Supply Chain Management (Web)

A Flask rewrite of the original CLI script. Same five roles (Factory, Wholesaler,
Vendor, Customer, Billing), same signup/login/password rules, same actions —
just running as a website on your machine instead of a terminal menu.

## 1. Install requirements

You need Python 3.9+ and a running MySQL server.

```bash
cd supply_chain_web
python3 -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r requirements.txt
```

## 2. Create the database

```bash
mysql -u root -p < schema.sql
```

This creates the `grocery` database and every table the app uses (user
tables per role, inventories, transfers, requests, cart, billing, sales).

> **Note:** the original script's `vendor_inventory` table was global (not
> actually scoped per vendor, even though the CLI queried it as if it were).
> This schema fixes that — each vendor now has their own inventory rows —
> so "View Inventory" as a vendor shows only what belongs to you.

## 3. Point the app at your database

By default it connects with `host=localhost, user=root, password=12345678cz,
database=grocery` (the same as your script). Override with environment
variables if yours differ:

```bash
export DB_HOST=localhost
export DB_USER=root
export DB_PASSWORD=your_password
export DB_NAME=grocery
```

## 4. (Optional) Enable the AI features — 100% free, runs locally

Two pages use a local AI model via **Ollama** — free, no API key, no
account, and no data leaves your machine:

- **Factory → AI restocking advisor** — reads current inventory and
  outstanding wholesaler requests, flags what's low and what to
  manufacture next.
- **Customer → AI shopping assistant** — you describe what you want
  (e.g. "I'm making pasta tonight") and it recommends items that are
  actually in stock, never invented ones.

Setup (one-time):

1. Install Ollama from **https://ollama.com** (Windows, Mac, Linux).
2. Start it — it usually runs automatically after install, or run
   `ollama serve` yourself.
3. Pull a small, fast model:
   ```bash
   ollama pull llama3.2
   ```
   (About 2GB. `phi3` or `gemma2:2b` are good lighter alternatives if
   your machine is older — set `OLLAMA_MODEL=phi3` as an environment
   variable if you use a different one.)

That's it — no signup, no API key, no per-request cost. If Ollama isn't
running, those two pages just show a friendly message telling you how to
start it — everything else in the app works normally without it.

## 5. Run it

```bash
python3 app.py
```

Then open **http://localhost:5000** in your browser.

Also open `app.py` and change `app.secret_key` to something private before
you use this beyond your own machine — it signs the login session cookie.

## What's included

- **Landing page** — pick your designation, same as the CLI's main menu.
- **Signup** — per role, with the "suggest a strong password" flow, live
  password-strength requirements, duplicate-username check, and SHA-256
  hashing before storage (never stored in plain text) — all identical to
  the original script's logic.
- **Login** — checks the hashed password against the role's user table.
- **Factory** — manufacture items (sets both inventory and price list),
  view inventory, transfer to a wholesaler, view/fulfill/cancel incoming
  wholesaler requests.
- **Wholesaler** — pull in factory transfers (auto-adds to inventory),
  add/update inventory manually, request items from a factory, supply
  items to a vendor, view full inventory.
- **Vendor** — receive shipments from a wholesaler (auto-adds to your own
  inventory), view your inventory, view your sales history.
- **Customer** — browse items across all vendors, add to cart, view cart,
  proceed to billing.
- **Billing** — view every customer's cart, generate an itemized bill
  (preview then confirm, same two-step flow as the CLI), view billing
  history, and "empty cart" which sells the cart's items against a chosen
  vendor's stock and logs each sale.
- **AI restocking advisor** (factory) and **AI shopping assistant**
  (customer) — see section 4 above. Optional; the rest of the app doesn't
  depend on them.

## Left out on purpose

The original script opens a webcam/image window (`cv2.imshow`) on startup
as a splash screen — that's a desktop-only behavior with no web equivalent,
so it's omitted here. Everything else is a 1:1 port.

## Fixed along the way

- `sell_item()` in the original had a SQL typo (`FOR UPDATE vendor_inventory
  SET ...`, which isn't valid SQL) — the web version uses a normal `UPDATE`.
- `vendor_inventory` is now properly scoped per vendor (see note above).
