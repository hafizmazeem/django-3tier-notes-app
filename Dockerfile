FROM python:3.9-slim

ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install the pure-python MySQL client and gunicorn instantly
RUN pip install --no-cache-dir pymysql gunicorn

COPY requirements.txt /app/

# Remove mysqlclient from requirements if it's there, and install the rest
RUN sed -i '/mysqlclient/d' requirements.txt && pip install --no-cache-dir -r requirements.txt

COPY . /app/

EXPOSE 8000

CMD ["gunicorn", "notesapp.wsgi:application", "--bind", "0.0.0.0:8000"]
