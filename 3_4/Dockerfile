FROM docker:cli

WORKDIR /app

COPY builder.sh .

RUN chmod 755 builder.sh

ENTRYPOINT ["/app/builder.sh"]