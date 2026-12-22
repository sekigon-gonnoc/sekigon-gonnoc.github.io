
FROM ruby:2.7

# Minimal packages needed to run Jekyll (nodejs for some asset pipelines)
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    build-essential \
    nodejs \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/jekyll

# Copy Gemfile early to leverage build cache if present
COPY Gemfile /srv/jekyll/

RUN gem install bundler -v 2.4.22 --no-document

# Entrypoint handles installing gems and running `jekyll serve`
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 4000

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["serve"]
