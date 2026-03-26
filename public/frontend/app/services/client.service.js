angular.module('molApp')
  .service('ClientService', ['$http', function($http) {

    var API = '/api/v1/clients';

    this.getAll = function() {
      return $http.get(API);
    };

    this.get = function(id) {
      return $http.get(API + '/' + id);
    };

    this.create = function(client) {
      return $http.post(API, { client: client });
    };

    this.update = function(id, client) {
      return $http.put(API + '/' + id, { client: client });
    };

    this.destroy = function(id) {
      return $http.delete(API + '/' + id);
    };
  }]);