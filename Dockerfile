FROM cgr.dev/chainguard/wolfi-base:latest AS builder

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

WORKDIR /opt/epaper
ADD requirements.txt /opt/epaper

RUN apk add --no-cache \
        python-3.14 \
        python-3.14-dev \
        python-3.14-tk \
        py3.14-pip \
        py3.14-virtualenv \
        build-base \
        tk-dev \
        zlib-dev \
        libjpeg-turbo-dev \
        freetype-dev \
        linux-headers \
    && python3.14 -m virtualenv /opt/virtualenv \
    && /opt/virtualenv/bin/pip install --upgrade pip \
    && /opt/virtualenv/bin/pip install -r requirements.txt

FROM cgr.dev/chainguard/wolfi-base:latest

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

RUN apk add --no-cache \
    python-3.14 \
    python-3.14-tk \
    tk \
    libjpeg-turbo \
    zlib \
    freetype

COPY --from=builder /opt/virtualenv /opt/virtualenv

WORKDIR /opt/epaper

ADD piaware-epaper.py /opt/epaper
ADD epaper.ttf /opt/epaper

CMD ["/opt/virtualenv/bin/python", "/opt/epaper/piaware-epaper.py"]
