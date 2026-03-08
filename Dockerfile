FROM python:3.12-slim

# Set working directory
WORKDIR /ComplianceQAPipeline

# Install system dependencies required for psycopg2 and other packages
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    gcc \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file and install python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Set Python path
ENV PYTHONPATH=/ComplianceQAPipeline

# Command to run the application main simulation
CMD ["python", "server.py"]
