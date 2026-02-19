import app.services.user as user_service
from app.dto.user import UserCreateRequest, UserCreateResponse, UserGetResponse
from fastapi import APIRouter

router = APIRouter(prefix="/seeker", tags=["Seeker"])


@router.get("", response_model=UserGetResponse)
def get_user_endpoint():
    return user_service.get_user()


@router.post("", response_model=UserCreateResponse)
def create_user_endpoint(user: UserCreateRequest):
    return user_service.create_user(user)
