FROM ubuntu:22.04
RUN apt update && apt install -y python3 python3-dev python3-requests
COPY requirements.txt
RUN pip install -r requirements.txt

COPY . .
CMD ["python3"]
