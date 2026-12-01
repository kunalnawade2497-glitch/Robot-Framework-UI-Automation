
import json
from pathlib import Path


def get_user_data(user_type):

    file_path = (
        Path(__file__).resolve().parent.parent
        / "testdata"
        / "users.json"
    )

    with open(file_path, "r", encoding="utf-8") as file:
        data = json.load(file)

    if user_type not in data:
        raise ValueError(
            f"User type '{user_type}' not found"
        )

    return data[user_type]
