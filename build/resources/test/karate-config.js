function fn() {
  var env = karate.env;
  karate.log('karate.env =', env);

  if (!env) {
    env = 'test';
  }

  var config = {
    baseUrl: 'https://api.escuelajs.co/api/v1',
    defaultHeaders: {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    },
    connectTimeout: 30000,
    readTimeout: 30000
  };

  if (env === 'dev') {
    config.baseUrl = 'https://api.escuelajs.co/api/v1';
  } else if (env === 'test') {
    config.baseUrl = 'https://api.escuelajs.co/api/v1';
  }

  karate.configure('connectTimeout', config.connectTimeout);
  karate.configure('readTimeout', config.readTimeout);

  return config;
}
