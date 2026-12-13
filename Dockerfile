FROM python:3.12-slim
WORKDIR /app
COPY backend/vowtrail-main/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/vowtrail-main ./backend/vowtrail-main
COPY frontend ./frontend
ENV DB_PATH=/var/data/vowtrail.db
EXPOSE 8000
CMD ["sh", "-c", "uvicorn main:app --app-dir backend/vowtrail-main --host 0.0.0.0 --port ${PORT:-8000}"]
