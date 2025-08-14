# Builder stage
FROM public.ecr.aws/neato-base-images/golang:1.22.2-alpine as builder

# Set the working directory
WORKDIR /app

# Copy the source code
COPY src/ .

# Tidy and download dependencies
RUN go mod init binrecon
RUN go mod tidy

# Build the application
RUN CGO_ENABLED=0 GOOS=linux go build -o /binrecon

# Final stage
FROM public.ecr.aws/docker/library/alpine:latest

# Copy the binary from the builder stage
COPY --from=builder /binrecon /binrecon

# Command to run the application
CMD ["/binrecon"]