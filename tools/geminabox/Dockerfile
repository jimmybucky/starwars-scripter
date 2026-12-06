FROM docker.io/library/ruby:4.0.9

RUN gem install bundler

WORKDIR /usr/src/app

COPY . .
RUN bundle install

EXPOSE 9292

CMD ["bundle", "exec", "rackup", "--host", "0.0.0.0", "-p", "9292"]
