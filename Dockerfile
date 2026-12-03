FROM haskell:9.8-slim

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    TERM=xterm-256color

WORKDIR /workspace

CMD ["ghci"]
