# This is Dockerfile. It is a set of instructions to create Docker images
# Import the python slim image
FROM python:3.9-slim
# Set the working directory
WORKDIR /app
# Copy the requirements file and run the dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Copy the application code
COPY . .
# Set the environmental variables for flask app
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000
# Expose the port at which flask app runs
EXPOSE 5000
# Command to run the flask app
CMD ["flask", "run"]
