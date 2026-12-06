require_relative "app/router"

def main
  router = SWScripterRouter.new
  router.start
end

main if __FILE__ == $0
