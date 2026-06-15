


use MusteriBilgiSistemi
create table Musteri(
m_no int primary key not null identity(1,1),
m_adi nvarchar(50),
m_soyadi nvarchar(50),
m_adres nvarchar(150),
m_telefon nvarchar(20)
);
create table Arac(
arac_no int primary key not null identity(1,1),
a_model nvarchar(20),
marka nvarchar(50),
plaka nvarchar(20),
fiyat decimal(18,2)
);
create table Satıs(
sat_no int primary key not null identity(1,1),
m_no int foreign key (m_no) references Musteri(m_no),
arac_no int foreign key (arac_no) references Arac(arac_no),
sat_tarihi datetime,
sat_fiyat decimal(18,2)
);
create table Alim(
alim_no int primary key not null identity(1,1),
m_no int foreign key (m_no) references Musteri(m_no),
arac_no int foreign key (arac_no) references Arac(arac_no),
alim_tarihi datetime,
alim_fiyat decimal(18,2)
);

select * from Musteri
insert into Musteri values('Turgut','Özseven','Turhal/Tokat','121646516416');
insert into Musteri values('Mustafa','Çağlayan','Meram/Konya','465245212323');
insert into Musteri values('Ahmet','Kara','Zile/Tokat','472376298362');
insert into Musteri values('Murat','Beyaz','Turhal/Tokat','385235293859');
insert into Musteri values('Elif','Kurt','Beşiktaş/İstanbul','948752835293');
insert into Musteri values('Ayşe','Uçar','Taşova/Amasya','487394698292');
insert into Musteri values('Bülent','Ayar','Turhal/Tokat','232378572352');

select * from Arac
insert into Arac values('2004','Fiat Marea','38VTYS3838',100000);
insert into Arac values('2020','renault Megan','38VTYS3839',110000);
insert into Arac values('2010','Ford Focus','38VTYS3840',120000);
insert into Arac values('2023','Volkswagen Golf','38VTYS3841',250000);
insert into Arac values('2000','Opel Astra','38VTYS3842',82000);

select * from Satıs
insert into Satıs values(1,1,'2022.05.04',170000);
insert into Satıs values(4,5,'2020.06.01',115000);
insert into Satıs values(7,4,'2023.06.15',270000);
insert into Satıs values(2,1,'2010.07.02',17500);

select * from Alim
insert into Alim values(3,1,'2022.05.04',190000);
insert into Alim values(6,1,'2020.06.01',525000);
insert into Alim values(2,5,'2023.06.15',370000);
insert into Alim values(1,2,'2010.07.02',17500);
insert into Alim values(5,3,'2021.08.22',156800);