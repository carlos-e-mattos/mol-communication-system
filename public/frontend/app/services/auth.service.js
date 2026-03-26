angular.module('molApp')
  .service('AuthService', ['$http', '$window', '$q', function($http, $window, $q) {

    var API = '/api/v1/auth';

    this.login = function(email, password) {
      return $http.post(API + '/login', { user: { email: email, password: password } })
        .then(function(response) {
          var token = response.headers('Authorization').replace('Bearer ', '');
          $window.localStorage.setItem('jwt_token', token);
          $window.localStorage.setItem('current_user', JSON.stringify(response.data.user));
          return response.data;
        });
    };

    this.logout = function() {
      return $http.delete(API + '/logout')
        .finally(function() {
          $window.localStorage.removeItem('jwt_token');
          $window.localStorage.removeItem('current_user');
        });
    };

    this.isAuthenticated = function() {
      return !!$window.localStorage.getItem('jwt_token');
    };

    this.currentUser = function() {
      var user = $window.localStorage.getItem('current_user');
      return user ? JSON.parse(user) : null;
    };

    this.requireAuth = function() {
      var deferred = $q.defer();
      if (this.isAuthenticated()) {
        deferred.resolve();
      } else {
        deferred.reject('not_authenticated');
      }
      return deferred.promise;
    };
  }]);