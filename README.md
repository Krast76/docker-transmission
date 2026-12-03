# docker-transmission

Alpine-based Transmission daemon with the [flood-for-transmission](https://github.com/johman10/flood-for-transmission) web UI.

### Compose

```yaml
services:
  transmission:
    image: krast/docker-transmission
    container_name: transmission
    environment:
      - TRANSMISSION_USER=user
      - TRANSMISSION_PASSWORD=password
    ports:
      - "9091:9091"
      - "12345:12345"
      - "12345:12345/udp"
    volumes:
      - /path/to/torrents:/var/lib/transmission
      - transmission-config:/etc/transmission-daemon

volumes:
  transmission-config:
```

The web UI is available at `http://<host>:9091/transmission/web/`.

### Environment variables

| Variable                  | Default                       |
| ------------------------- | ----------------------------- |
| `TRANSMISSION_USER`       | `transmission`                |
| `TRANSMISSION_PASSWORD`   | `transmission`                |
| `TRANSMISSION_DIR`        | `/var/lib/transmission`       |
| `TRANSMISSION_INCOMPLETE` | `/var/lib/transmission/temps` |
