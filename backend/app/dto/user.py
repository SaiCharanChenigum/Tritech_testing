from pydantic import BaseModel, Field


class User(BaseModel):
    name: str = Field(..., min_length=2, max_length=50)
    mobile: str = Field(..., min_length=10, max_length=15)
    age: int = Field(..., ge=0, le=120)


class UserCreateRequest(BaseModel):
    name: str = Field(..., min_length=2, max_length=50)
    mobile: str = Field(..., min_length=10, max_length=15)
    age: int = Field(..., ge=0, le=120)


class UserGetResponse(BaseModel):
    message: str
    user: User


class UserCreateResponse(BaseModel):
    message: str
    user: User
