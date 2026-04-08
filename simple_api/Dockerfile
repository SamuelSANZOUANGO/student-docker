# build stage
FROM python:3.11-slim as builder

RUN apt-get update && apt-get install -y \
    gcc build-essential \
    libsasl2-dev libldap2-dev libssl-dev

RUN pip install --prefix=/install flask flask_httpauth flask_simpleldap python-dotenv

# runtime stage
FROM python:3.11-slim

COPY --from=builder /install /usr/local

COPY student_age.py /app/student_age.py
WORKDIR /app

EXPOSE 5000
CMD ["python", "student_age.py"]
