# Star Wars Scripter

This is a fan made project written for the purpose of a Ruby Web Development Demonstration. This project was deigned to be as light-weight as possible due to the scale of the project. Sinatra was used as the Web Framework with Active Record as the Entity Framework, ERB as the Templating Engine and MiniTest as the Testing Framework.

The Database used for this project is SQLite3 for development and PostgreSQL for production.

The site is live and can be found at [starwars-scripter.net](https://starwars-scripter.net)

## Star Wars Scripter CLI

Much of the core logic of the application can be found in the [tools/cli_sw_scripter](https://github.com/jimmybucky/starwars-scripter/tree/main/tools/cli-sw-scripter) folder. This is the part of the system that extracts the data from the original film scripts. These files were created from pdf files using pdftotext.

```console
pdftotext -layout starwars.pdf
```

This part of the project is also used by the Active Record migration seeds to extract the data and add it to the database.

To run the CLI navigate to the folder tools/cli-sw-scripter and execute the following:

```text
bundle install
ruby cli_sw_scripter.rb

==========================================
      starwars script data generator
==========================================
    film: Star Wars
    scene: 1

    no of scenes: 485
    no of characters: 59
    no of pages: 156
------------------------------------------
 z. change film (starwars, empire, jedi)

 a. show all scenes
 f. show all characters

 e. show scene events
 c. show scene characters

 n. next scene
 p. previous scene
 s. change scene
------------------------------------------
 m. show menu
 x. exit
```

The CLI also has a small number of tests. To run these tests execute the following:

```console
rake test
```

## Star Wars Scripter Sinatra Website

This project is very much a working progress. As mentioned on the site, as of this moment in time characters are only referenced to scenes by spoken text which means not all characters are included in all scenes they appear in and some characters are missing completely (R2-D2 and Chewbacca). The reason for going live is due to time constraints. Sadly, developing this site is not going to pay the rent.

Scheduled for future releases are the following:

* More Characters
* Non spoken Scene Character References
* Location and Vehicle References
* Search Facility
* Further Testing

This project started out as a hobby project but when deciding to move back into full time development it became a serious project. Due to the limited time I had to build a demonstration project it was ideal due to it's scale. The object was to try and include as many different aspects of Ruby and web development as possible. This included a database, Active Record, ERB, a web service and AJAX.

The project was tackled using a SCRUM approach.

Generally I am a big fan and advocate of Test Driven Development and Behaviour Driven Development but due to time constraints I had to make the decision to unfortunately skip on more in-depth testing. This is something I do intend to add as soon as possible.

To run the Star Wars Scripter website run any of the following:

### Running Locally with SQLite3

```console
bundle install
bundle exec rake db:migrate db:seed
rackup -p 1977
```

### Running in Docker Container with SQLite3

```console
docker build --tag starwars-scripter .
docker run --name starwars-scripter -p 1977:1977 --restart always -d starwars-scripter
docker exec -it starwars-scripter bundle exec rake db:migrate db:seed
```

or

```console
docker build --tag starwars-scripter .
docker run --name starwars-scripter --detach \ 
 --publish 1977:1977 \
 --restart always \
 starwars-scripter
docker exec -it starwars-scripter bundle exec rake db:migrate db:seed
```

### Running in Docker Container with PostgreSQL 

Create a .env file and add the following values:

```text
DB_USERNAME=username
DB_PASSWORD=password
```

```console
docker compose up -d
docker compose exec web bundle exec rake db:migrate db:seed
```
