create database classe_room_workshop;
use classe_room_workshop;

-- Créez d'abord ces deux tables dans votre base de données :

create table clients (
id_client int auto_increment primary key,
nom varchar(50),
email varchar (50)

);

create table commandes(
id_command int auto_increment primary key,
id_client int, foreign key (id_client) references clients(id_client),
date_commande date,
montant int
);

-- Insertion de Données

insert into clients(nom,email) 
values ("FADAL","fadaldrame97@gmail.com"),("Oumar","Oumar@yahoo.fr"),("Aminata","Aminata08@gmail.com")
;
insert into clients(nom,email) values ("Soda","drameSoda@yahoo.com"), ("Coumba","coumba100@gmail.com");
select* from clients;
insert into commandes (id_client,date_commande,montant)values(1,"2026-04-15",50);
select* from commandes;
update commandes
set date_commande= "2025-01-25"
where id_client=1;
select* from commandes;
delete from commandes 
where montant= 50;
insert into commandes (id_client,date_commande,montant)values(3,"2025-03-19",70),(2,"2024-02-10",40);
insert into commandes (date_commande,montant)values("2023-07-19",90),("2021-02-11",120);
insert into commandes (id_client,date_commande,montant)values(5,"2025-03-19",300),(2,"2024-02-10",520);
insert into commandes (id_client,date_commande,montant)values(1,"2020-02-19",300),(3,"2017-01-20",220);
select* from commandes;
select * from clients;

    -- Exercice 1 : INNER JOIN
-- Affichez tous les clients qui ont passé au moins une commande avec les détails
-- de leurs commandes.

select clients.id_client, clients.nom, date_commande, commandes.montant
from clients
inner join commandes
on clients.id_client=commandes.id_client ;


-- Exercice 2 : LEFT JOIN
-- Affichez tous les clients avec leurs commandes, y compris ceux qui n'ont jamais commandé.

select clients.id_client, clients.nom, date_commande, commandes.montant
from clients
left join commandes
on clients.id_client=commandes.id_client ;

-- Exercice 3 : RIGHT JOIN
-- Affichez toutes les commandes avec les clients qui les ont passées, en incluant
-- aussi les commandes dont le client n'existe pas (au cas où un client aurait été supprimé).

select clients.id_client, clients.nom, date_commande, commandes.montant
from clients
right join commandes
on clients.id_client=commandes.id_client ;

-- Exercice 4 : Clients sans commandes
-- Affichez la liste des clients qui n'ont jamais passé de commande.

select clients.nom
from clients
join commandes
on clients.id_client != commandes.id_client ;

select clients.nom
from clients
join commandes
on clients.id_client = commandes.id_client where commandes.montant > 200
