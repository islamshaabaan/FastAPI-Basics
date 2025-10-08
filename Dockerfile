#1. Create the base environment which where our application will run
# Base image
FROM python:3.11-slim AS base

#2. Set up a work directory
WORKDIR /app

#3. Copy dependencies to the working directory (for Docker caching)
COPY pyproject.toml uv.lock ./

#4. Install dependencies with uv
RUN pip install uv && uv sync --frozen
#RUN pip install --no-cache-dir -r requirements.txt

#5. Copy the application code to the working directory
COPY . .

#6. Expose the port the app runs on
EXPOSE 8003

#7. Set the default command to run the application
CMD ["uv", "run", "uvicorn","main:app", "--reload", "--host", "0.0.0.0", "--port", "8003"]