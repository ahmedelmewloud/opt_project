# Image de base : Jupyter + Spark + PySpark + Java déjà installés et configurés
FROM jupyter/pyspark-notebook:spark-3.5.0

USER root

# Driver JDBC PostgreSQL + dépendances Python
RUN apt-get update && \
    apt-get install -y --no-install-recommends libpostgresql-jdbc-java && \
    rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir psycopg2-binary nbformat

USER ${NB_UID}
WORKDIR /home/jovyan/work
