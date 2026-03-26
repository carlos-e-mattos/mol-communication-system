angular.module('molApp')
  .controller('CommunicationController', ['$scope', 'CommunicationService', 'ClientService', function($scope, CommunicationService, ClientService) {
    $scope.communications = [];
    $scope.clients = [];
    $scope.editing = null;
    $scope.form = { client_id: '', communication_type: '', content: '' };
    $scope.error = null;
    $scope.showForm = false;

    var statusLabels = { pending: 'Pendente', sent: 'Enviado', failure: 'Falha' };
    var typeLabels = { email: 'E-mail', sms: 'SMS' };

    $scope.statusLabel = function(s) { return statusLabels[s] || s; };
    $scope.typeLabel = function(t) { return typeLabels[t] || t; };
    $scope.statusClass = function(s) { return 'badge badge-' + s; };

    function load() {
      CommunicationService.getAll().then(function(r) { $scope.communications = r.data; });
      ClientService.getAll().then(function(r) { $scope.clients = r.data; });
    }

    $scope.newCommunication = function() {
      $scope.editing = null;
      $scope.form = { client_id: '', communication_type: '', content: '' };
      $scope.error = null;
      $scope.showForm = true;
    };

    $scope.editCommunication = function(c) {
      $scope.editing = c.id;
      $scope.form = { client_id: c.client.id, communication_type: c.communication_type, content: c.content };
      $scope.error = null;
      $scope.showForm = true;
    };

    $scope.saveCommunication = function() {
      $scope.error = null;
      var action = $scope.editing
        ? CommunicationService.update($scope.editing, $scope.form)
        : CommunicationService.create($scope.form);

      action.then(function() {
        $scope.showForm = false;
        $scope.editing = null;
        load();
      }).catch(function(response) {
        $scope.error = response.data.errors ? response.data.errors.join(', ') : 'Erro ao salvar.';
      });
    };

    $scope.deleteCommunication = function(id) {
      if (!confirm('Confirmar exclusão?')) return;
      CommunicationService.destroy(id).then(load);
    };

    $scope.cancel = function() {
      $scope.showForm = false;
      $scope.editing = null;
      $scope.error = null;
    };

    load();
  }]);