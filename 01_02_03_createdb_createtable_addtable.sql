create database libary_management
create schema libary;

create type status as enum ('active', 'inactive');

create table libary.Member (
	id_member serial not null primary key, 
	fullname varchar(50) not null,
	email varchar(20) not null unique,
	phonenumber integer,
	birth_date date,
	address varchar(20),
	status_member status, 
	join_date timestamptz
);

create table libary.Book(
	id_book serial not null primary key,
	isbn varchar(50) unique,
	title text not null,
	published_year int not null,
	author varchar(50) not null,
	total_copies int not null default 0 check(total_copies > 0),
	available_copies int,
	id_genres int not null REFERENCES libary.Genres(id_genres) ON DELETE CASCADE
);

create table libary.Genres(
	id_genres serial not null primary key,
	name_genres varchar(50) not null unique,
	description text not null
);
create table libary.Author(
	id_author serial not null primary key,
	name_author varchar(50) not null,
	biography text not null	
);

create table libary.Book_Author(
	primary key (id_author, id_book),
	id_book int not null REFERENCES libary.Book(id_book) ON DELETE CASCADE,
	id_author int not null references libary.Author(id_author) ON DELETE CASCADE
);



create table libary.Loans(
	id_loan serial not null primary key,
	loan_date  timestamptz not null default now(),
	due_date timestamptz not null,
	return_date timestamp
);

create table libary.loan_item(
	id_loan_item serial not null primary key,
	id_loan int not null references libary.loans(id_loan) on delete cascade,
	id_member int not null references libary.member(id_member) on delete cascade,
	id_book int not null references libary.book(id_book) on delete cascade,
	quantity int not null check (quantity > 0),
	return_quantity int not null check(return_quantity >= 0)
)
