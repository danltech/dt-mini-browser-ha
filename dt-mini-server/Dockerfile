FROM ghcr.io/danltech/dt-mini-browser-server@sha256:c7a7ed0f743b5197107042ff86b2aa4f9b6a629a574ae820a04284f429f754f1

USER root
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Healthcheck für HTTP und HTTPS
HEALTHCHECK --interval=60s --timeout=10s --start-period=20s --retries=3 \
  CMD python -c "import ssl,urllib.request as u; c=ssl._create_unverified_context(); exec('try: u.urlopen(\'http://127.0.0.1:8080/ping\',timeout=4)\nexcept Exception: u.urlopen(\'https://127.0.0.1:8080/ping\',timeout=4,context=c)')"

ENTRYPOINT ["/entrypoint.sh"]
CMD ["python", "/app/server.py"]
