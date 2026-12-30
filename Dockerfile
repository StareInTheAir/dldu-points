FROM ghcr.io/voidzero-dev/vite-plus:1.12.0@sha256:3f8cc3c3c4e1ae9f506a369ac9552774e8bb51c32546f35a5dd2d41f6a49be2a AS build

ARG DLDU_POINTS_API_KEY
ARG DLDU_POINTS_GIT_HASH

WORKDIR /app
COPY --chown=vp:vp . .

RUN vp install --frozen-lockfile && vpr build

FROM docker.io/nginx:stable-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce AS production
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
