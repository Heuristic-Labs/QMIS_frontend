FROM node:22-alpine AS build
WORKDIR /src
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
# Same-origin API behind the ALB (/api/* -> backend)
ENV VITE_API_BASE_URL=/api/v1 \
    VITE_USE_API_AUTH=true \
    VITE_USE_API_ADMISSIONS=true \
    VITE_USE_API_FINANCE=true \
    VITE_USE_API_TASKS=true \
    VITE_ENABLE_DEMO_LOGINS=false
RUN npm run build
# Workaround: src/services/apiClient.js reads env via new Function("...import.meta..."),
# which throws in browsers, so it falls back to http://127.0.0.1:8000/api/v1.
# Point that fallback at the same-origin API. Remove once apiClient.js uses import.meta.env.
RUN grep -rl 'http://127.0.0.1:8000' dist | xargs -r sed -i 's#http://127\.0\.0\.1:8000/api/v1#/api/v1#g' \
 && ! grep -rq 'http://127.0.0.1:8000/api/v1' dist

FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /src/dist /usr/share/nginx/html
EXPOSE 80
