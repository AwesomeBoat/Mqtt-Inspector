# Image for the PySide6 window (app.py).
FROM python:3.13-slim

# Qt draws windows with Linux system libraries that the slim image lacks:
# OpenGL (libgl1, libegl1), fonts, keyboard (xkbcommon), X11 drawing (libxcb-*)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libegl1 libglib2.0-0 libfontconfig1 libdbus-1-3 \
    libxkbcommon0 libxkbcommon-x11-0 libx11-xcb1 \
    libxcb-cursor0 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 \
    libxcb-randr0 libxcb-render-util0 libxcb-shape0 libxcb-xinerama0 libxcb-xkb1 \
    fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Same versions as uv.lock
RUN pip install --no-cache-dir paho-mqtt==2.2.0 pyside6-essentials==6.12.0

COPY app.py mqtt_client.py style.qss ./

# Tell Qt to draw through X11 (the screen we lend to the container)
ENV QT_QPA_PLATFORM=xcb

CMD ["python", "-u", "app.py"]
