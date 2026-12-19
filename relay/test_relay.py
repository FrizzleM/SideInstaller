import asyncio
import hashlib
import unittest
from aiohttp import ClientSession
from aiohttp.test_utils import TestServer
from server import create_app, CHUNK

KEY = "test-key-00000000000000000000"

class RelayTest(unittest.IsolatedAsyncioTestCase):
    async def test_large_and_empty_file_auth_and_disconnect(self):
        app = create_app("https://relay.example", KEY)
        async with TestServer(app) as server, ClientSession() as client:
            with self.assertRaises(Exception):
                await client.ws_connect(server.make_url("/host"))
            for count in (25 * 1024 * 1024 + 13, 0):
                async with client.ws_connect(server.make_url("/host"), headers={"Authorization": "Bearer " + KEY}) as host:
                    await host.send_json({"name": "file.bin", "size": count})
                    ready = await host.receive_json()
                    path = "/" + ready["link"].split("/", 3)[3]
                    expected = hashlib.sha256()
                    async def produce():
                        self.assertEqual((await host.receive_json())["type"], "download")
                        left = count
                        while left:
                            data = b"z" * min(CHUNK, left)
                            expected.update(data)
                            await host.send_bytes(data)
                            self.assertEqual((await host.receive_json())["type"], "ack")
                            left -= len(data)
                        await host.send_json({"type": "done"})
                    job = asyncio.create_task(produce())
                    digest = hashlib.sha256()
                    async with client.get(server.make_url(path)) as response:
                        self.assertEqual(response.status, 200)
                        self.assertEqual(int(response.headers["Content-Length"]), count)
                        async for chunk in response.content.iter_chunked(CHUNK):
                            digest.update(chunk)
                    await job
                    self.assertEqual(expected.digest(), digest.digest())
                await asyncio.sleep(.05)
                async with client.get(server.make_url(path)) as response:
                    self.assertEqual(response.status, 404)

if __name__ == "__main__":
    unittest.main()
