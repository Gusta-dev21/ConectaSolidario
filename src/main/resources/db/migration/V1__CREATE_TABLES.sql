CREATE TABLE users(
    id UUID primary key,
    name varchar(200) not null,
    email varchar(200) not null unique,
    password varchar(255) not null,
    creation_at timestamp default current_timestamp


);

CREATE TABLE donations(
    id UUID primary key,
    description varchar(200) not null,
    quantity integer not null,
    user_id uuid references users(id)

);

CREATE TABLE campaings(
    id UUID primary key,
    name varchar(200) not null,
    description varchar(200) not null,
    startDate date not null,
    endDate date not null
);

CREATE TABLE volunteer(
    id uuid primary key,
    name varchar(200) not null,
    email varchar(200) not null unique,
    availability varchar(200) not null


);

CREATE TABLE beneficiary(
    id uuid primary key,
    name varchar(200) not null,
    contact varchar(10) not null,
    address varchar not null

);

CREATE TABLE inventory(
    id uuid primary key,
    item_name varchar(200) not null,
    quantity integer not null,
    category varchar(200) not null

);