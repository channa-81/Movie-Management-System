FROM tomcat:9-jdk17
LABEL maintainer="Channa-81"
RUN rm -rf /usr/local/tomcat/webapps/ROOT
COPY target/movieCrud.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 2025
CMD ["catalina.sh", "run"]

    
