function fn() {
  var env = karate.env; // obtener el entorno de Java
  karate.log('karate.env system property was:', env);
  
  // Configuración por defecto
  if (!env) {
    env = 'dev';
  }
  
  var config = {
    baseUrl: 'https://jsonplaceholder.typicode.com',
    apiVersion: 'v1'
  };
  
  // Configuración específica por entorno
  if (env == 'dev') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com';
  } else if (env == 'qa') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com';
  } else if (env == 'prod') {
    config.baseUrl = 'https://jsonplaceholder.typicode.com';
  }
  
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);
  
  return config;
}
