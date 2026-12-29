from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def root():
    return {"name":"Practice API", "version":"0.1.0"}


@app.get("/health")
def health():
    return {"status": "ok"}

