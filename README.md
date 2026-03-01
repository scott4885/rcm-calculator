# 🦷 Insurance RCM Denied-Claims Calculator

**Practice Edge** · Free lead magnet tool

---

## What It Does

A single-page calculator that shows dental practices exactly how much money they're losing to claim denials — and upsells them to the Dental AI Starter Kit ($97).

**Inputs:**
- Monthly claims submitted
- Average claim value
- Current denial rate (pre-filled at industry avg 15%)
- Hours spent reworking denials
- Staff hourly rate

**Outputs (calculated live):**
- Monthly & annual revenue lost to denials
- Staff cost wasted on rework
- Total annual financial impact
- Automation recovery potential (50% denial reduction scenario)

**Lead capture:**
- Email gate on "Download Full RCM Report" button
- Generates a personalized HTML report as a downloadable file
- Emails stored in `localStorage` (Mailchimp/Resend hookup pending)

**CTA:**
- Links to Dental AI Starter Kit product page

---

## Stack

- Pure HTML/CSS/JS — no frameworks, no build step
- nginx:alpine Docker container
- Deployed via Coolify on DigitalOcean VPS

---

## Deployment

### Build & run locally
```bash
docker build -t rcm-calculator .
docker run -p 8080:80 rcm-calculator
# → http://localhost:8080
```

### Deploy to VPS (manual)
```bash
ssh -i ~/.openclaw/workspace/credentials/do-vps/id_ed25519 root@142.93.182.236
docker build -t rcm-calculator . && \
docker rm -f rcm-calculator 2>/dev/null; \
docker run -d --name rcm-calculator --network coolify \
  --restart unless-stopped -p 3030:80 rcm-calculator
```

---

## Connect Email Capture

Edit the `captureEmail()` function in `index.html` to call Resend or Mailchimp:

```js
// After localStorage.setItem(...)
await fetch('https://api.resend.com/contacts', {
  method: 'POST',
  headers: {
    'Authorization': 'Bearer YOUR_KEY',
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({ email, audience_id: 'YOUR_AUDIENCE_ID', unsubscribed: false })
});
```

---

## Files

```
rcm-calculator/
├── index.html      ← entire app (calculator + results + email gate + CTA)
├── Dockerfile      ← nginx:alpine container
├── nginx.conf      ← gzip + cache headers + health check
└── README.md
```
