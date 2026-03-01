create table ecommercedbdev.products (
product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
product_name VARCHAR(255) NOT NULL,
product_price DECIMAL(10,2) NOT NULL,
seller_userid BIGINT NOT NULL UNIQUE);

insert into ecommercedbdev.products (product_name,product_price,seller_userid) values ('lipstick',400,1);

create table ecommercedbdev.user_types (
user_type_id INT AUTO_INCREMENT PRIMARY KEY,
user_type VARCHAR(255) NOT NULL UNIQUE
);

insert into ecommercedbdev.user_types(user_type) values ("SELLER");

create table ecommercedbdev.users (
user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
delivery_address VARCHAR(500) NOT NULL,
email_id VARCHAR(100) NOT NULL UNIQUE,
password VARCHAR(100) NOT NULL,
user_type_id INT NOT NULL UNIQUE,
CONSTRAINT fk_user_type_id FOREIGN KEY (user_type_id)
    REFERENCES user_types(user_type_id)
);

docker run --name mysql-container -e MYSQL_ROOT_PASSWORD=root123 -e MYSQL_DATABASE=mydb -p 3307:3306 -d mysql:latest
docker exec -it mysql-container mysql -u root -p
docker start mysql-container