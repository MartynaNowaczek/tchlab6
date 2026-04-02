FROM alpine:latest AS builder
ARG VERSION
WORKDIR /build
RUN echo $VERSION > version.txt

FROM nginx:alpine
RUN apk add --no-cache curl

COPY --from=builder /build/version.txt /version.txt

CMD sh -c 'echo "<html><body>" > /usr/share/nginx/html/index.html && \
echo "<h1>Etap 2</h1>" >> /usr/share/nginx/html/index.html && \
echo "<p><b>Hostname:</b> $(hostname)</p>" >> /usr/share/nginx/html/index.html && \
echo "<p><b>Wersja:</b> $(cat /version.txt)</p>" >> /usr/share/nginx/html/index.html && \
echo "</body></html>" >> /usr/share/nginx/html/index.html && \
nginx -g "daemon off;"'

HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -f http://localhost/ || exit 1

EXPOSE 80