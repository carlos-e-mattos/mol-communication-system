angular.module('molApp', ['ngRoute'])
  .config(['$routeProvider', '$httpProvider', function($routeProvider, $httpProvider) {

    $routeProvider
      .when('/login', {
        templateUrl: '/frontend/app/views/login.html',
        controller: 'LoginController'
      })
      .when('/clients', {
        templateUrl: '/frontend/app/views/clients.html',
        controller: 'ClientController',
        resolve: { auth: ['AuthService', function(AuthService) {
          return AuthService.requireAuth();
        }]}
      })
      .when('/communications', {
        templateUrl: '/frontend/app/views/communications.html',
        controller: 'CommunicationController',
        resolve: { auth: ['AuthService', function(AuthService) {
          return AuthService.requireAuth();
        }]}
      })
      .otherwise({ redirectTo: '/login' });

    $httpProvider.interceptors.push('AuthInterceptor');
  }])

  .factory('AuthInterceptor', ['$window', function($window) {
    return {
      request: function(config) {
        var token = $window.localStorage.getItem('jwt_token');
        if (token) {
          config.headers['Authorization'] = 'Bearer ' + token;
        }
        return config;
      }
    };
  }])

  .run(['$rootScope', '$location', 'AuthService', function($rootScope, $location, AuthService) {
    $rootScope.isAuthenticated = function() {
      return AuthService.isAuthenticated();
    };

    $rootScope.$on('$routeChangeError', function() {
      $location.path('/login');
    });
  }]);