KOKORO_URL = os.getenv("KOKORO_URL", "http://kokoro-tts:8880")

@app.post("/api/tts-kokoro")
async def text_to_speech_kokoro(req: TTSRequest):
    file_id = f"{uuid.uuid4()}.mp3"
    out_path = OUTPUT_DIR / file_id
    async with httpx.AsyncClient(timeout=60.0) as client:
        res = await client.post(
            f"{KOKORO_URL}/v1/audio/speech",
            json={"model": "kokoro", "input": req.text, "voice": "af_heart"},
        )
        res.raise_for_status()
        out_path.write_bytes(res.content)
    return {"audio_url": f"/api/files/{file_id}"}
