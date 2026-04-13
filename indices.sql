create table users (
	id int auto_increment primary key,
	name varchar(100),
	email varchar(20),
	city varchar(20)
);

insert into users (name, email, city) values 
("Carlos", "carlos@gmail.com", "Medellin"),
("Sofia", "sofia@gmail.com", "Cali"),
("Andrea", "andrea@gmail.com", "Manizales"),
("Andres", "Andres@gmail.com", "Pereira"),
("Lucas", "lucas@gmail.com", "Medellin")

explain select * from users u where email = "andrea@gmail.com"

create index idx_email on users(email);
create index idx_email_name on users(email, name);



create table pedidos (
	id int auto_increment primary key,
	user_id int,
	status varchar(20),
	total decimal(10,2),
	fecha date
);

insert into pedidos (user_id, status, total, fecha) values 
(1, "paid", 150000, "2026-01-10"),
(2, "pendiente", 89000.50, "2026-02-18"),
(3, "paid", 230000, "2026-03-09"),
(1, "cancelado", 45000, "2026-03-05"),
(4, "paid", 310000.75, "2026-02-25")

create index idx_user_id on pedidos(user_id);
create index idx_status on pedidos(status);

SELECT * FROM pedidos WHERE user_id = 1;
SELECT * FROM pedidos WHERE status = 'PAID';
SELECT * FROM pedidos WHERE user_id = 1 AND status = 'PAID';