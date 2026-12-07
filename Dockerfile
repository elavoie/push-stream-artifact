FROM alpine:latest

WORKDIR /home

# Install Dependencies
RUN apk add openjdk8 make texlive git

# Download the specs
RUN git clone https://github.com/elavoie/push-stream-specs.git 

# Download the tla+ toolbox
RUN cd push-stream-specs
RUN wget https://github.com/tlaplus/tlaplus/releases/download/v1.7.4/tla2tools.jar
RUN mv tla2tools.jar push-stream-specs/tla2tools-1.7.4.jar

# Download the Python implementations
RUN apk add python3 py3-pip
RUN git clone https://github.com/elavoie/push-stream-python.git
RUN pip install --editable push-stream-python --break-system-packages

