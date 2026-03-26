angular.module('molApp')
  .service('CommunicationService', ['$http', function($http) {

    var API = '/api/v1/communications';

    this.getAll = function() {
      return $http.get(API);
    };

    this.get = function(id) {
      return $http.get(API + '/' + id);
    };

    this.create = function(communication) {
      return $http.post(API, { communication: communication });
    };

    this.update = function(id, communication) {
      return $http.put(API + '/' + id, { communication: communication });
    };

    this.destroy = function(id) {
      return $http.delete(API + '/' + id);
    };
  }]);