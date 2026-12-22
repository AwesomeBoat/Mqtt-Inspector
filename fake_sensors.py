"""Test tool: publishes fake sensor values so the inspector has traffic."""
import os
import random
import time

import paho.mqtt.client as mqtt

# Read the broker address from the environment (set by Docker later).
# No variable set -> fall back to "localhost", so it still works on my PC.
host = os.environ.get("MQTT_HOST", "localhost")


port = int(os.environ.get("MQTT_PORT", "1883")) # Read mqtt port for env vars

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.connect(host, port)
print(f"Connected to {host}:{port}")
client.loop_start()  # network handled in the background, we just publish

while True:
    client.publish("home/living/temperature", round(random.uniform(21, 23), 1))
    client.publish("home/living/humidity", random.randint(45, 50))
    client.publish("home/energy/power", f'{{"w": {round(random.uniform(300, 320), 1)}}}')
    client.publish("esp32/status", "online")
    print("Published 4 messages")
    time.sleep(2)
