# Use official Dart runtime as base image
FROM dart:stable AS build

# Set working directory
WORKDIR /app

# Copy pubspec files
COPY pubspec.yaml ./

# Get dependencies
RUN dart pub get

# Copy the rest of the application
COPY . .

# Compile to native executable for better performance
RUN dart compile exe bin/server.dart -o bin/server

# Build minimal runtime image
FROM debian:bullseye-slim

# Install runtime dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copy the compiled executable from build stage
COPY --from=build /app/bin/server /app/bin/server

# Copy the public directory for static files
COPY --from=build /app/public /app/public

# Set working directory
WORKDIR /app

# Expose port 9000
EXPOSE 9000

# Run the server
CMD ["/app/bin/server"]
