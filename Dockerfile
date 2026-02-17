# Use official Tomcat image
FROM tomcat:10.1-jdk17

# Remove default apps (optional but clean)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your WAR file into Tomcat
COPY sample.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat port
EXPOSE 9091

# Start Tomcat
CMD ["catalina.sh", "run"]
