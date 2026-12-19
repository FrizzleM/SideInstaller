"""Optional SideInstaller Multi download relay. No files are saved by the relay."""
import asyncio
import hmac
import json
import os
import re
import secrets
from dataclasses import dataclass, field
from urllib.parse import urlsplit
from aiohttp import web, WSMsgType

CHUNK = 65536
TTL = 3600
MAX_HOSTS = 8

@dataclass
class Share:
    ws: web.WebSocketResponse
    name: str
    size: int
    queue: asyncio.Queue = field(default_factory=lambda: asyncio.Queue(maxsize=1))
    busy: bool = False

def create_app(origin: str, key: str) -> web.Application:
    parsed = urlsplit(origin)
    if parsed.scheme != "https" or not parsed.hostname or parsed.username or parsed.password or parsed.path not in ("", "/") or parsed.query or parsed.fragment:
        raise ValueError("PUBLIC_ORIGIN must be an HTTPS origin")
    if len(key) < 24:
        raise ValueError("RELAY_KEY must contain at least 24 characters")
    origin = origin.rstrip("/")
    shares: dict[str, Share] = {}
    app = web.Application(client_max_size=4096)

    async def host(request):
        supplied = request.headers.get("Authorization", "")
        if not hmac.compare_digest(supplied.encode(), ("Bearer " + key).encode()):
            raise web.HTTPUnauthorized()
        if len(shares) >= MAX_HOSTS:
            raise web.HTTPServiceUnavailable()
        ws = web.WebSocketResponse(max_msg_size=CHUNK + 1024, heartbeat=20)
        await ws.prepare(request)
        token = None
        try:
            async with asyncio.timeout(TTL):
                meta = await ws.receive_json(timeout=15)
                name = meta.get("name")
                size = meta.get("size")
                if not isinstance(name, str) or type(size) is not int or size < 0 or size > (2**63 - 1):
                    raise ValueError("invalid metadata")
                name = re.sub(r"[^A-Za-z0-9._ -]", "_", name[:100]).strip(". ") or "shared-file"
                token = secrets.token_urlsafe(32)
                share = shares[token] = Share(ws, name, size)
                await ws.send_json({"type": "ready", "link": f"{origin}/share/{token}"})
                async for msg in ws:
                    if not share.busy or msg.type not in (WSMsgType.BINARY, WSMsgType.TEXT):
                        break
                    if msg.type == WSMsgType.BINARY:
                        if not 0 < len(msg.data) <= CHUNK:
                            break
                        await asyncio.wait_for(share.queue.put(msg.data), 60)
                    elif json.loads(msg.data) == {"type": "done"}:
                        await asyncio.wait_for(share.queue.put(None), 60)
                    else:
                        break
        except (ValueError, TypeError, AttributeError, asyncio.TimeoutError, ConnectionError):
            pass
        finally:
            if token:
                shares.pop(token, None)
            await ws.close()
        return ws

    async def download(request):
        share = shares.get(request.match_info["token"])
        if not share or share.ws.closed:
            raise web.HTTPNotFound()
        if share.busy:
            raise web.HTTPConflict(text="A download is already in progress.")
        share.busy = True
        response = web.StreamResponse(headers={
            "Content-Type": "application/octet-stream",
            "Content-Disposition": f'attachment; filename="{share.name}"',
            "Content-Length": str(share.size),
            "Cache-Control": "no-store",
            "Referrer-Policy": "no-referrer",
            "X-Content-Type-Options": "nosniff",
        })
        complete = False
        try:
            await response.prepare(request)
            await share.ws.send_json({"type": "download"})
            remaining = share.size
            while True:
                chunk = await asyncio.wait_for(share.queue.get(), 60)
                if chunk is None:
                    if remaining:
                        raise ConnectionError("truncated transfer")
                    complete = True
                    break
                if len(chunk) > remaining:
                    raise ConnectionError("invalid transfer length")
                await asyncio.wait_for(response.write(chunk), 60)
                remaining -= len(chunk)
                await share.ws.send_json({"type": "ack"})
            await response.write_eof()
        except (ConnectionError, asyncio.TimeoutError, asyncio.CancelledError):
            if request.transport:
                request.transport.close()
        finally:
            share.busy = False
            if not complete:
                await share.ws.close()
        return response

    app.router.add_get("/host", host, allow_head=False)
    app.router.add_get("/share/{token}", download, allow_head=False)
    return app

if __name__ == "__main__":
    web.run_app(create_app(os.environ["PUBLIC_ORIGIN"], os.environ["RELAY_KEY"]),
                host="127.0.0.1", port=int(os.getenv("PORT", "8787")), access_log=None)
