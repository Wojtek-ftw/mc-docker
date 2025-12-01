FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    wget \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /server

ENTRYPOINT ["/server/entrypoint.sh"]

CMD ["@user_jvm_args.txt", "@libraries/net/neoforged/neoforge/21.1.172/unix_args.txt", "nogui"]
