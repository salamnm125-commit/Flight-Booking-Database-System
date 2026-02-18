create database flightbooking;
use flightbooking;
create table passengers(passenger_id int primary key,p_name varchar(50),tickets_nmbr int); 
insert into passengers(passenger_id,p_name,tickets_nmbr)values
(1,'john smith',0177200658),
(2,'jennifer smith',0178410326);

select * from passengers;




CREATE TABLE Flights (flight_number VARCHAR(50), Departure VARCHAR(50),arrival VARCHAR(50),
departure_time DATETIME,arrival_time DATETIME,distance_miles INT,seat_class varchar(50));
describe flights;
INSERT INTO Flights(flight_number, departure, arrival, departure_time, arrival_time,distance_miles, seat_class)VALUES
('1490', 'Los Angeles', 'San Francisco', '2019-04-05 08:20', '2019-04-05 09:35', 236, 'Economy class'),
('1473', 'San Francisco', 'Los Angeles', '2019-04-07 02:00', '2019-04-07 03:15', 236, 'Economy class');

select * from flights;



CREATE TABLE Pricedetail(passenger_id INT,price DECIMAL(10,2),
FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id));
insert into Pricedetail(passenger_id,price)values
(1,357.60),
(2,357.60);

select * from Pricedetail;



-- inner join
select * from passengers
inner join Pricedetail
on passengers.passenger_id=Pricedetail.passenger_id;



