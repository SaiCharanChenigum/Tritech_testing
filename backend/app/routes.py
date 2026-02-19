from app.api.job_seeker import router as job_seeker_router
from app.api.user import router as user_router
from fastapi import APIRouter

api_router = APIRouter(prefix="/api/v1")
api_router.include_router(user_router, tags=["User"])
api_router.include_router(job_seeker_router, tags=["Seeker"])
