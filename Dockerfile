FROM node:24-bookworm-slim
WORKDIR /app
ADD civic-source.tar.gz ./
RUN npm ci && npm run build
ENV NODE_ENV=production
ENV PORT=5000
EXPOSE 5000
CMD ["npm", "start"]
