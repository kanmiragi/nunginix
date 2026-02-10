ARG VERSION=24.04
FROM ubuntu:${VERSION}
RUN apt-get update
RUN apt-get install -y curl nginx
RUN apt-get clean 
RUN rm -rf /var/lib/apt/lists/*
EXPOSE 80  
ENTRYPOINT ["nginx", "-g"]
CMD ["daemon off;"]