# เซิร์ฟเวอร์ห้องออนไลน์ AutoHoop (design 15.7) — Render สร้างจากไฟล์นี้เอง
# server.pck = ไฟล์เกมชุดเดียวกับเว็บ (มี sim/ + server/) · รันเฉพาะ res://server/room_server.gd ไม่เปิดหน้าจอ
FROM debian:bookworm-slim
ARG GODOT=4.7.2-stable
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates wget unzip \
 && wget -q https://github.com/godotengine/godot/releases/download/${GODOT}/Godot_v${GODOT}_linux.x86_64.zip \
 && unzip -q Godot_v${GODOT}_linux.x86_64.zip \
 && mv Godot_v${GODOT}_linux.x86_64 /usr/local/bin/godot && chmod +x /usr/local/bin/godot \
 && rm -f Godot_v${GODOT}_linux.x86_64.zip && apt-get purge -y wget unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY server.pck /app/server.pck
CMD ["sh", "-c", "godot --headless --main-pack /app/server.pck -s res://server/room_server.gd"]
