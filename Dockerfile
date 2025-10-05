# Use official slim Python 3.11 image
FROM python:3.11-slim

# Create non-root user with UID 1000
RUN useradd -m -u 1000 user

# Set working directory
WORKDIR /home/user

# Copy requirements and main app as the new user
COPY --chown=user:user requirements.txt .
COPY --chown=user:user main.py .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Set environment variable and expose port
ENV APP_PORT=7408
EXPOSE 7408

# Ensure the non-root user is used
USER user

# Add local .local/bin to PATH for installed scripts
ENV PATH=/home/user/.local/bin:$PATH

# Run the FastAPI app with uvicorn
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7408"]
