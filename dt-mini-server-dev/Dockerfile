FROM ghcr.io/danltech/dt-mini-browser-server@sha256:2f8bce0549ce5abb83f9341a461a874e6dbc005b3b982d419608d6ccd084e0c4

USER root
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Healthcheck für HTTP und HTTPS
HEALTHCHECK --interval=60s --timeout=10s --start-period=20s --retries=3 \
  CMD python -c "import ssl,urllib.request as u; c=ssl._create_unverified_context(); exec('try: u.urlopen(\'http://127.0.0.1:8086/ping\',timeout=4)\nexcept Exception: u.urlopen(\'https://127.0.0.1:8086/ping\',timeout=4,context=c)')"

ENTRYPOINT ["/entrypoint.sh"]
CMD ["python", "/app/server.py"]
