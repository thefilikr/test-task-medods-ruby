FROM ruby:3.2

RUN apt-get update -qq && apt-get install -y nodejs postgresql-client build-essential

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN gem install bundler -v 2.4.10 && bundle install --jobs 4 --retry 3

COPY . .

CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails db:create db:migrate && bundle exec rails s -b 0.0.0.0"]
