import os

from fastapi import FastAPI

app = FastAPI(title="secure-k8s-platform demo")


@app.get("/")
def root():
    return {"service": "secure-k8s-platform", "version": os.getenv("APP_VERSION", "dev")}


@app.get("/healthz")
def healthz():
    return {"status": "ok"}
