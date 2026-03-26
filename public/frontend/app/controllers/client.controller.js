angular.module('molApp')
  .controller('ClientController', ['$scope', 'ClientService', function($scope, ClientService) {
    $scope.clients = [];
    $scope.editing = null;
    $scope.form = { name: '', email: '', phone: '' };
    $scope.error = null;
    $scope.showForm = false;

    function loadClients() {
      ClientService.getAll().then(function(response) {
        $scope.clients = response.data;
      });
    }

    $scope.newClient = function() {
      $scope.editing = null;
      $scope.form = { name: '', email: '', phone: '' };
      $scope.error = null;
      $scope.showForm = true;
    };

    $scope.editClient = function(client) {
      $scope.editing = client.id;
      $scope.form = { name: client.name, email: client.email, phone: client.phone };
      $scope.error = null;
      $scope.showForm = true;
    };

    $scope.saveClient = function() {
      $scope.error = null;
      var action = $scope.editing
        ? ClientService.update($scope.editing, $scope.form)
        : ClientService.create($scope.form);

      action.then(function() {
        $scope.showForm = false;
        $scope.editing = null;
        loadClients();
      }).catch(function(response) {
        $scope.error = response.data.errors ? response.data.errors.join(', ') : 'Erro ao salvar.';
      });
    };

    $scope.deleteClient = function(id) {
      if (!confirm('Confirmar exclusão?')) return;
      ClientService.destroy(id).then(loadClients);
    };

    $scope.cancel = function() {
      $scope.showForm = false;
      $scope.editing = null;
      $scope.error = null;
    };

    loadClients();
  }]);