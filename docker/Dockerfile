# This docker file is to create a docker Image of a deepforge server
FROM node:24.23.0-bookworm

EXPOSE 8888

LABEL maintainer1.name="Brian Broll"\
      maintainer1.email="brian.broll@gmail.com"

LABEL maintainer2.name="Umesh Timalsina"\
      maintainer2.email="umesh.timalsina@vanderbilt.edu"

SHELL ["/bin/bash", "-c"]

COPY utils/install-conda.sh /tmp/install-conda.sh
RUN bash /tmp/install-conda.sh

ENV PATH=/root/miniconda3/bin:$PATH
ENV NODE_ENV=production

WORKDIR /deepforge
COPY . /deepforge

RUN echo '{"allow_root": true}' > /root/.bowerrc && mkdir -p /root/.config/configstore/ && \
    echo '{}' > /root/.config/configstore/bower-github.json

RUN git config --global url.https://github.com/.insteadOf ssh://git@github.com/ && \
    npm ci --omit=dev && ln -s /deepforge/bin/deepforge /usr/local/bin

#Set up the data storage
RUN deepforge config blob.dir /data/blob && \
    deepforge config mongo.dir /data/db

ENTRYPOINT ["deepforge", "start", "--server"]
