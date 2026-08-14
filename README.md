## Docker homework setup guide

### Create Docker network

```
docker network create hw-net
```

### Build and run server
```
# Build the server image
docker build -f Dockerfile.server -t netcat-server .

# Run the server container
docker run --rm -it --name netcat-server --network hw-net netcat-server
```

### Build and run client
```
# Apply group permissions in Terminal 2
newgrp docker

# Build the client image
docker build -f Dockerfile.client -t netcat-client .

# Run the client container
docker run --rm -it --network hw-net netcat-client
```

### Excpected result
From clientside
```
[+] Waiting for server netcat-server:8080 to become available...
[+] Server is reachable! Connecting...
```

From serverside
```
[+] Starting Netcat server on 0.0.0.0:8080...
[!] Client disconnected. Waiting for a new connection...
```

