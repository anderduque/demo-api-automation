function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'dev';
  }
  var config = {
    env: env,
    geocodingBaseUrl: 'https://geocoding-api.open-meteo.com/v1/search',
    forecastBaseUrl: 'https://api.open-meteo.com/v1/forecast',
    defaultCity: 'Bogota'
  }
  return config;
}
