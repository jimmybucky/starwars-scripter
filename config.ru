require './app'

Dir.glob('./app/{config,models,factories,controllers}/*.rb').each { | file | require file }

map('/') {
  run IndexController
}

map('/film') {
  run FilmController
}

map('/character') {
  run CharacterController
}

map('/scripter') {
  run ScipterController
}
