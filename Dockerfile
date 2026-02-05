# Use an official Python runtime as a parent image
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Copy the requirements file into the container
COPY requirements.txt .

# Install the necessary libraries (Flask, scikit-learn, etc.)
RUN pip install --no-cache-dir -r requirements.txt

# Copy all your project files (app.py, models, templates) into the container
COPY . .

# Expose port 5000 for the Flask app
EXPOSE 5000

# Run the application
CMD ["python", "app.py"]
