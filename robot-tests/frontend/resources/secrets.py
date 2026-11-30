from pathlib import Path
from robot.api.types import Secret


def get_variables():
    values = {}

    env_file = Path(__file__).parent.parent.parent / ".env"

    with open(env_file, encoding="utf-8") as file:
        for line in file:
            line = line.strip()

            if not line or line.startswith("#"):
                continue

            key, value = line.split("=", 1)
            values[key] = value

    return {
        "ADMIN_USER": Secret(values["ADMIN_USER"]),
        "ADMIN_PASSWORD": Secret(values["ADMIN_PASSWORD"]),

        "USER_USER": Secret(values["USER_USER"]),
        "USER_PASSWORD": Secret(values["USER_PASSWORD"]),

        "MYYJA_USER": Secret(values["MYYJA_USER"]),
        "MYYJA_PASSWORD": Secret(values["MYYJA_PASSWORD"]),
    }