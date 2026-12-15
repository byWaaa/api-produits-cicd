# Build stage: compile and publish the API
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY src/API_Produits/API_Produits.csproj src/API_Produits/
RUN dotnet restore src/API_Produits/API_Produits.csproj
COPY src/API_Produits/ src/API_Produits/
RUN dotnet publish src/API_Produits/API_Produits.csproj -c Release -o /app/publish --no-restore

# Runtime stage: only the runtime and the published files
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 8080
ENTRYPOINT ["dotnet", "API_Produits.dll"]
