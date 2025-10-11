#1.Start from a base image:using the spark image
FROM spark:python3-java17

#2.permanant environment variable to add and exacute spark
ENV PATH=$PATH:/opt/spark/bin

#3. Set the working directory to/app
WORKDIR /app

#4. switch to 'root' user for permission to instal; softwares
USER root

#5. copy the requirments.txt file
COPY requirements.txt .
# Run pip install to install the libraries
RUN pip install -r requirements.txt

#6. copy the entire content of your buildpoint(pipeline folder) into the /app working directory in the container.
COPY . .

#7. Make the container listen on the host os port
EXPOSE 4040

#8. Switch back to the default user
USER spark