angular.module('molApp')
  .controller('AuthController', ['$scope', '$location', 'AuthService', function($scope, $location, AuthService) {
    $scope.currentUser = AuthService.currentUser();

    $scope.logout = function() {
      AuthService.logout().finally(function() {
        $scope.currentUser = null;
        $location.path('/login');
      });
    };
  }])

  .controller('LoginController', ['$scope', '$location', 'AuthService', function($scope, $location, AuthService) {
    if (AuthService.isAuthenticated()) {
      $location.path('/clients');
    }

    $scope.credentials = { email: '', password: '' };
    $scope.error = null;
    $scope.loading = false;

    $scope.login = function() {
      $scope.loading = true;
      $scope.error = null;

      AuthService.login($scope.credentials.email, $scope.credentials.password)
        .then(function() {
          $location.path('/clients');
        })
        .catch(function() {
          $scope.error = 'E-mail ou senha inválidos.';
        })
        .finally(function() {
          $scope.loading = false;
        });
    };
  }]);