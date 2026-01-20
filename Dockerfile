FROM python:3.9-slim
WORKDIR /app
COPY required.txt .
RUN pip install --no-cache-dir -r required.txt

COPY . .

ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000

EXPOSE 5000
ENTRYPOINT ["flask"]
