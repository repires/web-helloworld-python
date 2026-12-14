FROM python:3.12-alpine

# Update pip to use latest version
RUN pip3 install --no-cache-dir --upgrade pip

# Grab Flask, the most extremely awesome Python module ever!
RUN pip3 install --no-cache-dir Flask

# Dev tools (can be removed for production)
# RUN apt-get -y update && apt-get -y install vim curl jq

# Copy in the source file
COPY ./web-hello.py /

WORKDIR /
CMD python3 web-hello.py


