# The most minimumalistic dockerfile possible.
#  No embedded python support, no unit-testing, no aliases.
ARG IMAGE=intersystemsdc/irishealth-community
ARG IMAGE=intersystemsdc/iris-community
FROM $IMAGE

WORKDIR /home/irisowner/dev

COPY ./web /home/irisowner/web
COPY ./iris.script /tmp/iris.script

RUN --mount=type=bind,src=.,dst=. \
    iris start IRIS && \
	iris session IRIS < /tmp/iris.script && \
    iris stop IRIS quietly
