FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    cups \
    cups-client \
    printer-driver-splix \
    ghostscript \
    poppler-utils \
    usbutils \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m printeruser && usermod -aG lp,lpadmin printeruser

COPY print.sh /print.sh
RUN chmod +x /print.sh

ENTRYPOINT ["/print.sh"]
