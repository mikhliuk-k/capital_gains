FROM ruby:4.0.0-slim

RUN apt update && \
    apt install -y build-essential && \
    apt clean && rm -rf /var/cache/apt/lists

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN bundle install

COPY . ./

CMD ["bin/capital_gains"]
