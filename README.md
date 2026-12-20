# WeatherNova
A responsive India-focused weather web app.

## Run locally
Open `index.html` in a browser. For best PWA/service-worker behavior, serve this folder from a local static server or deploy it to a static host.

## Deploy to Netlify
Extract the ZIP and upload the extracted `WeatherNova` folder to https://app.netlify.com/drop.

## Data and limitations
- Forecast: Open-Meteo.
- Place search: Open-Meteo geocoding, India Post PIN lookup, and OpenStreetMap Nominatim fallback on explicit search.
- Not every village/hamlet or alternate spelling will be present in public geocoding datasets.
- Forecasts are model estimates at selected coordinates, not guaranteed village weather-station observations.
- This project does not include official IMD alerts, AQI, radar maps, or historical weather.
