FROM python:3.13-slim

WORKDIR /app

# Only library the sensors need; pinned to the version in uv.lock
RUN pip install --no-cache-dir paho-mqtt==2.2.0

COPY fake_sensors.py .

# -u = unbuffered: print() shows up in "docker logs" right away
CMD ["python", "-u", "fake_sensors.py"]
