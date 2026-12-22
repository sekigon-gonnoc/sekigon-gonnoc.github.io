
# Docker usage — serve only (simple)


Build image and run Jekyll serve (binds to host port 4000):

```bash
docker-compose up --build
```

To include future-dated posts in the preview, set `INCLUDE_FUTURE` to `1` or `true`:

```bash
INCLUDE_FUTURE=1 docker-compose up --build
```

Or with docker directly:

```bash
docker build -t jekyll-site .
docker run --rm -it -p 4000:4000 -v "$PWD":/srv/jekyll jekyll-site
```

Visit http://localhost:4000 to view the site. The container runs `bundle exec jekyll serve --host 0.0.0.0` by default.

