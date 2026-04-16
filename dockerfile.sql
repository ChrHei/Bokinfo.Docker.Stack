FROM mcr.microsoft.com/mssql/server:2022-latest

USER root

RUN echo "Step 1/4: Installing base packages"
RUN  apt-get update \
    && apt-get install -y curl gnupg

RUN echo "Step 2/4: Adding Microsoft package signing key and repository"
RUN curl -fsSL https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor -o /usr/share/keyrings/microsoft-prod.gpg \
    && . /etc/os-release \
    && curl -fsSL https://packages.microsoft.com/config/ubuntu/${VERSION_ID}/mssql-server-2022.list -o /etc/apt/sources.list.d/mssql-server-2022.list

RUN echo "Step 3/4: Installing SQL Server Full-Text Search"
RUN apt-get update \
    && ACCEPT_EULA=Y apt-get install -y mssql-server-fts

RUN echo "Step 4/4: Cleaning up apt cache"
RUN apt-get clean \
    && rm -rf /var/lib/apt/lists/*

USER mssql
