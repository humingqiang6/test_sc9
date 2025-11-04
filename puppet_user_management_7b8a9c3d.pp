# Clase Puppet para gestionar usuarios del sistema
class user_management {
  # Parámetro para definir una lista de usuarios
  Array[Hash] $users = []

  # Iterar sobre la lista de usuarios y crearlos
  $users.each |$user_data| {
    $username = $user_data['name']
    $ensure = $user_data['ensure'] ? {
      'present' => 'present',
      'absent' => 'absent',
      default => 'present'
    }
    $uid = $user_data['uid'] ? {
      String => $user_data['uid'],
      default => undef
    }
    $gid = $user_data['gid'] ? {
      String => $user_data['gid'],
      default => undef
    }
    $comment = $user_data['comment'] ? {
      String => $user_data['comment'],
      default => undef
    }
    $home = $user_data['home'] ? {
      String => $user_data['home'],
      default => "/home/${username}",
    }
    $shell = $user_data['shell'] ? {
      String => $user_data['shell'],
      default => '/bin/bash',
    }
    $groups = $user_data['groups'] ? {
      Array => $user_data['groups'],
      default => [],
    }

    user { $username:
      ensure  => $ensure,
      uid     => $uid,
      gid     => $gid,
      comment => $comment,
      home    => $home,
      shell   => $shell,
      groups  => $groups,
    }

    # Crear directorio home si el usuario está presente
    if $ensure == 'present' {
      file { $home:
        ensure => directory,
        owner  => $username,
        group  => $username,
        mode   => '0755',
      }
    }
  }
}

# Definición de un tipo de recurso personalizado para añadir un usuario individual
define user_management::user(
  String $ensure = 'present',
  Optional[Integer] $uid = undef,
  Optional[Integer] $gid = undef,
  Optional[String] $comment = undef,
  Optional[String] $home = undef,
  Optional[String] $shell = '/bin/bash',
  Array[String] $groups = [],
) {
  user { $title:
    ensure  => $ensure,
    uid     => $uid,
    gid     => $gid,
    comment => $comment,
    home    => $home,
    shell   => $shell,
    groups  => $groups,
  }

  # Crear directorio home si el usuario está presente
  if $ensure == 'present' {
    $user_home = $home ? {
      String => $home,
      default => "/home/${title}",
    }
    file { $user_home:
      ensure => directory,
      owner  => $title,
      group  => $title,
      mode   => '0755',
    }
  }
}