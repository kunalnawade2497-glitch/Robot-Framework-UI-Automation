import json
from pathlib import Path


def get_test_data(file_name, data_key):
    project_root = Path(__file__).resolve().parent.parent
    file_path = project_root / "testdata" / file_name

    if not file_path.is_file():
        raise FileNotFoundError(f"Test data file not found: {file_path}")

    with open(file_path, "r", encoding="utf-8") as file:
        data = json.load(file)

    if data_key not in data:
        raise ValueError(
            f"Data key '{data_key}' not found in {file_name}"
        )

    return data[data_key]