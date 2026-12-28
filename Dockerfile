FROM python:3.10-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install python packages
# (the optional streamlit service builds with requirements-streamlit.txt)
ARG REQUIREMENTS=requirements.txt
COPY requirements.txt requirements-streamlit.txt ./
RUN pip install --no-cache-dir -r ${REQUIREMENTS}

# Copy the rest of the application
COPY . .

EXPOSE 8000 8501
