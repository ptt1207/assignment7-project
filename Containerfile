# using image fedora:latest
FROM fedora:latest

# install httpd and create the user "collin"
RUN dnf -y install httpd && dnf clean all && useradd collin

# create the /structure folder as "root" with permission "777"
RUN mkdir /structure && chmod 777 /structure

# create the index.hltm file
RUN echo "Containers are easy!" >/var/www/html/index.html

# switch to user "sync" and create the folder /structure/sync-work
USER sync
RUN mkdir /structure/sync-work

# switch to user "nobody" and create the folder /structure/nobody-work
USER nobody
RUN mkdir /structure/nobody-work

# switch back to "root"
USER root

# expose port 80
EXPOSE 80

# set the entrypoint
ENTRYPOINT ["/usr/sbin/httpd", "-DFOREGROUND"]


