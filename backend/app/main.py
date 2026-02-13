from app.api.user import router as user_router
from fastapi import FastAPI

app = FastAPI()

app.include_router(user_router)


@app.get("/")
def root():
    return {"message": "Server is run🚀"}
FGHFGHFGHFGH
