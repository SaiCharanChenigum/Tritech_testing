from app.routes import api_router as api_v1_router
from fastapi import FastAPI

app = FastAPI()

app.include_router(api_v1_router)  # Include the v1 API router


@app.get("/")
def root():
    return {"message": "Server is running🚀"}
