# Menggunakan base image Nginx Alpine
FROM nginx:1.27-alpine

# Metadata pembuat image
LABEL maintainer="Praktikum Docker <mahasiswa@example.com>"
LABEL description="Aplikasi Web Personal Profile berbasis Nginx"

# Menghapus file HTML bawaan Nginx
RUN rm -rf /usr/share/nginx/html/*

# Menyalin file aplikasi ke direktori Nginx
COPY ./app /usr/share/nginx/html

# Membuka port 80
EXPOSE 80

# Menjalankan Nginx
CMD ["nginx", "-g", "daemon off;"]
