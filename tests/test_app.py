from app.server import message


def test_message():
    assert message().strip()
