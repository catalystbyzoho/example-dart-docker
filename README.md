# Dart REST API Web Application

A modern, containerized Dart web application featuring three REST API endpoints and an interactive HTML interface. Built with the Shelf framework and optimized for Docker deployment.

## 🚀 Features

- **Three REST API Endpoints**:
  - `GET /api/time` - Returns current server time with multiple formats
  - `GET /api/random` - Generates random values (integer, decimal, boolean)
  - `POST /api/echo` - Echoes back JSON payloads with metadata

- **Interactive Web Interface**: Beautiful, gradient-styled HTML page with real-time API testing
- **Docker Ready**: Multi-stage Dockerfile for optimized production builds
- **CORS Enabled**: Cross-Origin Resource Sharing configured for browser compatibility
- **Port 9000**: Configured to run on port 9000 as specified

## 📋 Prerequisites

- **For Local Development**:
  - Dart SDK 3.0 or higher
  
- **For Docker Deployment**:
  - Docker installed on your system

## 🛠️ Project Structure

```
dart-docker/
├── bin/
│   └── server.dart          # Main server application
├── public/
│   └── index.html           # Interactive web interface
├── pubspec.yaml             # Dart dependencies
├── Dockerfile               # Docker configuration
├── .dockerignore           # Docker build exclusions
└── README.md               # This file
```

## 🏃 Running Locally (Without Docker)

1. **Install Dependencies**:
   ```bash
   cd /Users/renga-16116/Documents/dart-docker
   dart pub get
   ```

2. **Run the Server**:
   ```bash
   dart run bin/server.dart
   ```

3. **Access the Application**:
   - Open your browser to: `http://localhost:9000`
   - The interactive interface will load automatically

## 🐳 Running with Docker

### Build the Docker Image

```bash
cd /Users/renga-16116/Documents/dart-docker
docker build --platform=linux/amd64 -t dart-docker-app .
```

The build process uses a multi-stage approach:
- **Stage 1**: Compiles Dart code to a native executable
- **Stage 2**: Creates a minimal runtime image with only necessary components

### Run the Docker Container

```bash
docker run -p 9000:9000 dart-web-app
```

The application will be available at `http://localhost:9000`

### Run in Detached Mode

```bash
docker run -d -p 9000:9000 --name dart-api dart-web-app
```

### Stop the Container

```bash
docker stop dart-api
docker rm dart-api
```

## 📡 API Documentation

### 1. Get Server Time

**Endpoint**: `GET /api/time`

**Description**: Returns the current server time in multiple formats.

**Response Example**:
```json
{
  "timestamp": "2025-12-19T16:25:30.123Z",
  "unix": 1734627930123,
  "formatted": "2025-12-19 16:25:30.123",
  "timezone": "IST"
}
```

**cURL Example**:
```bash
curl http://localhost:9000/api/time
```

---

### 2. Generate Random Values

**Endpoint**: `GET /api/random`

**Description**: Generates random integer, decimal, and boolean values.

**Response Example**:
```json
{
  "number": 742,
  "decimal": 0.8374629,
  "boolean": true
}
```

**cURL Example**:
```bash
curl http://localhost:9000/api/random
```

---

### 3. Echo Request

**Endpoint**: `POST /api/echo`

**Description**: Echoes back the JSON payload with request metadata.

**Request Body**:
```json
{
  "message": "Hello, Dart!"
}
```

**Response Example**:
```json
{
  "echo": {
    "message": "Hello, Dart!"
  },
  "contentType": "application/json",
  "method": "POST",
  "receivedAt": "2025-12-19T16:25:30.456Z"
}
```

**cURL Example**:
```bash
curl -X POST http://localhost:9000/api/echo \
  -H "Content-Type: application/json" \
  -d '{"message": "Hello, Dart!"}'
```

## 🎨 Web Interface

The application includes a beautiful, interactive web interface accessible at the root URL (`http://localhost:9000`). Features include:

- **Modern Design**: Gradient backgrounds with glassmorphism effects
- **Real-time Testing**: Interactive buttons to test each API endpoint
- **Response Visualization**: Formatted JSON responses with status indicators
- **Smooth Animations**: Fade-in effects and hover transitions
- **Responsive Layout**: Works on desktop and mobile devices

## 🔧 Technical Details

### Dependencies

- **shelf** (^1.4.0): HTTP server framework
- **shelf_router** (^1.1.0): Routing middleware
- **shelf_static** (^1.1.0): Static file serving

### Docker Image Details

- **Base Image**: `dart:stable` (build stage), `debian:bullseye-slim` (runtime)
- **Compiled**: Native executable for optimal performance
- **Image Size**: Optimized with multi-stage build
- **Port**: Exposes port 9000

### CORS Configuration

The application includes CORS middleware allowing:
- All origins (`*`)
- Methods: GET, POST, PUT, DELETE, OPTIONS
- Headers: Origin, Content-Type, Accept

## 🧪 Testing the Application

### Using the Web Interface

1. Navigate to `http://localhost:9000`
2. Click the buttons for each endpoint
3. View the formatted JSON responses

### Using cURL

Test all endpoints with the provided cURL commands in the API Documentation section.

### Using Postman or Similar Tools

Import the following base URL: `http://localhost:9000`

Then test each endpoint as documented above.

## 📝 Development Notes

- The server logs all requests to the console
- Static files are served from the `public/` directory
- The application uses async/await for non-blocking I/O
- Error handling is implemented for the echo endpoint

## 🤝 Contributing

Feel free to fork this project and submit pull requests for any improvements.

## 📄 License

This project is open source and available for educational and commercial use.

## 🆘 Troubleshooting

**Port Already in Use**:
```bash
# Find process using port 9000
lsof -i :9000

# Kill the process or use a different port
```

**Docker Build Fails**:
- Ensure Docker is running
- Check that all files are present in the directory
- Verify Dart SDK version compatibility

**Cannot Access Application**:
- Verify the container is running: `docker ps`
- Check port mapping is correct: `-p 9000:9000`
- Ensure no firewall is blocking port 9000

---

**Built with ❤️ using Dart and Shelf Framework**
