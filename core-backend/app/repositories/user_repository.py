"""User Repository — supports the Auth & Access Filter (login, current user)."""

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.enums import Role
from app.repositories.models import User


class UserRepository:
    def __init__(self, session: Session):
        self.s = session

    def get(self, user_id: int) -> User | None:
        return self.s.get(User, user_id)

    def by_email(self, email: str) -> User | None:
        return self.s.scalar(select(User).where(User.email == email.lower()))

    def add(self, user: User) -> User:
        user.email = user.email.lower()
        self.s.add(user)
        self.s.flush()
        return user

    def team_member_ids(self) -> list[int]:
        """Every non-admin user. The prototype serves one team, so a new project is shared with all of them;
        administrators stay outside project data (least privilege)."""
        return list(self.s.scalars(select(User.user_id).where(User.role != Role.ADMIN)))
