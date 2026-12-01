# Stage 0 - Create from official AWS ECR Public Lambda Python 3.12 image
FROM public.ecr.aws/lambda/python:3.12
RUN dnf upgrade -y --releasever=latest && dnf install -y --releasever=latest tcsh && dnf clean all

# Stage 1 - Install dependencies
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt --target "${LAMBDA_TASK_ROOT}"

# Stage 2 - Copy Generate code
COPY ./purger/ ${LAMBDA_TASK_ROOT}/

# Stage 3 - Execute code
LABEL version="0.1" \
    description="Containerized Generate: Purger"
CMD [ "purger.purger_handler" ]