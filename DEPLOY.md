# Deploy guide (Render + Railway)

## 1. Push to GitHub
Upload this folder as a **private** repo (never commit a real `.env`).

## 2. Env variables
| Variable | Where from |
|---|---|
| API_ID, API_HASH | my.telegram.org |
| BOT_TOKEN | @BotFather |
| STRING_SESSION | Pyrogram v2 session of the assistant account |
| MONGO_DB_URI | MongoDB Atlas connection string (allow 0.0.0.0/0 in Network Access) |
| OWNER_ID | your Telegram user id |
| LOG_GROUP_ID | log group id (starts with -100), bot = admin, **voice chat must be ON** |
| SHRUTI_API_KEY | your song-API key |
| CACHE_CHANNEL | optional channel id for cached songs |

## 3. Render
1. Render -> New -> **Blueprint** -> pick your repo (uses `render.yaml`).
2. Fill the env vars when asked -> Apply.
3. Free plan: add the service URL to UptimeRobot (5 min interval) so it never sleeps.
   24/7 without pinger: switch to `type: worker` + `plan: starter` in render.yaml.

## 4. Railway
1. Railway -> New Project -> Deploy from GitHub repo (uses `railway.json` + Dockerfile).
2. Variables tab -> add the same env vars (or "Raw Editor" and paste sample.env).
3. Deploy. No port/domain needed; it runs as a background worker.

## Troubleshooting
- `String Session Not Filled` -> STRING_SESSION missing/invalid.
- `Turn On The Videochat` -> start a voice chat in the log group.
- `int() argument must be ... NoneType` -> API_ID / LOG_GROUP_ID / OWNER_ID empty.
