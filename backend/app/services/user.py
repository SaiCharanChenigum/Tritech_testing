from app.dto.user import User, UserCreateResponse, UserGetResponse


def get_user():
    # map dto to json
    return UserGetResponse(
        message="User fetched successfully",
        user=User(name="John Doe", mobile="1234567890", age=30),
    )


def create_user(user_data: User):
    return UserCreateResponse(
        message="User created successfully",
        user=User(name=user_data.name, mobile=user_data.mobile, age=user_data.age),
    )
