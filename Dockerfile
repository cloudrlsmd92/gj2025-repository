FROM ACCOUNT_ID.dkr.ecr.REGION_CODE.amazonaws.com/alpine:latest

WORKDIR /app
COPY ./APP_NAME /app/main
RUN apk update && \
    apk add --no-cache libc6-compat libstdc++ libgcc curl openssl && \
    apk upgrade --no-cache busybox && \
    chmod +x /app/main && \
    mkdir -p /log
EXPOSE 8080

CMD ["/bin/sh", "-c", "/app/main >> /log/APP_NAME.log 2>&1"]