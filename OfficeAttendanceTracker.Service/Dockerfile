#See https://aka.ms/customizecontainer to learn how to customize your debug container and how Visual Studio uses this Dockerfile to build your images for faster debugging.

FROM mcr.microsoft.com/dotnet/runtime:10.0 AS base
USER app
WORKDIR /app

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
ARG BUILD_CONFIGURATION=Release
WORKDIR /src
COPY global.json ./
COPY ["OfficeAttendanceTracker.Core/OfficeAttendanceTracker.Core.csproj", "OfficeAttendanceTracker.Core/"]
COPY ["OfficeAttendanceTracker.Service/OfficeAttendanceTracker.Service.csproj", "OfficeAttendanceTracker.Service/"]
RUN dotnet restore "./OfficeAttendanceTracker.Service/OfficeAttendanceTracker.Service.csproj"
COPY . .
WORKDIR "/src/OfficeAttendanceTracker.Service"
RUN dotnet build "./OfficeAttendanceTracker.Service.csproj" -c $BUILD_CONFIGURATION -o /app/build

FROM build AS publish
ARG BUILD_CONFIGURATION=Release
RUN dotnet publish "./OfficeAttendanceTracker.Service.csproj" -c $BUILD_CONFIGURATION -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "OfficeAttendanceTracker.Service.dll"]