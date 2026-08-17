import json
import sys

ENGINE = "python"


def main():
    try:
        request = json.loads(sys.stdin.readline())
        op = request.get("op")
        value = request.get("value")
        if op == "echo":
            result = value
        elif op == "reverse" and isinstance(value, str):
            result = value[::-1]
        elif op == "error":
            raise ValueError("requested_error")
        else:
            raise ValueError("unsupported_operation")
        print(json.dumps({"ok": True, "engine": ENGINE, "value": result}))
    except Exception as exc:
        print(json.dumps({"ok": False, "engine": ENGINE, "error": str(exc)}))


if __name__ == "__main__":
    main()
