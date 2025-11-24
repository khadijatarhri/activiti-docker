FROM tomcat:8.5-jdk8-openjdk

# Supprimer les applications par défaut de Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copier les fichiers WAR d'Activiti
COPY activiti-6.0.0/wars/*.war /usr/local/tomcat/webapps/

# Configuration de la mémoire Java
ENV JAVA_OPTS="-Djava.awt.headless=true -Xmx1024m -XX:+UseConcMarkSweepGC"

# Exposer le port 8080
EXPOSE 8080

# Démarrer Tomcat
CMD ["catalina.sh", "run"]

