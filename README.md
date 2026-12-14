# php-hyper-base-image

base image `swoole:php-8.4-alpine` with some extensions for projects

| PHP | runtime | builder (+ composer, git) | workflow |
|-----|---------|---------------------------|----------|
| 8.4 | `latest` | `builder` | `publish.yml` |
| 8.5 (Swoole 6.3.1) | `8.5` | `builder-8.5` | `publish-8.5.yml` |

Both versions use the same `Dockerfile`; `publish-8.5.yml` only replaces its base image.
