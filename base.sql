CREATE DATABASE mini_template;

USE mini_template;

CREATE TABLE produit(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name_product VARCHAR(50),
    img VARCHAR(50),
    descri VARCHAR(200),
    prix FLOAT(7,2)
);

INSERT INTO produit(name_product, img, descri, prix) VALUES 
('Collier fin doré', '0.jpg', 'Élégance subtile pour toutes vos tenues, ce collier fin doré ajoutera une touche de raffinement à votre style.', 35000.00),
('Collier multipendentif thème lune', '1.jpg', 'Un collier mystique avec des pendentifs lune qui illuminera votre look d’une touche céleste.', 45000.00),
('Collier multipendentif thème soleil', '2.jpg', 'Rayonnez avec ce collier unique aux pendentifs soleil, parfait pour briller en toute occasion.', 45000.00),
('Collier avec petits perles', '3.jpg', 'Délicat et charmant, ce collier à petites perles apporte une élégance naturelle à vos tenues.', 30000.00),
('Bracelet doré', '4.jpg', 'Un bracelet doré raffiné pour sublimer vos poignets avec élégance et simplicité.', 25000.00),
('Bracelet élégant', '5.jpg', 'Sublimez votre poignet avec ce bracelet chic et polyvalent, idéal pour toutes vos occasions.', 25000.00),
('Set de bracelets assortis', '6.jpg', 'Un ensemble de bracelets tendance à porter ensemble ou séparément pour un look stylé et moderne.', 50000.00),
('Boucles d’oreilles créoles dorées', '7.jpg', 'Classiques et intemporelles, ces créoles dorées apporteront une touche sophistiquée à votre look.', 28000.00),
('Boucles d’oreilles pierre bleue', '8.jpg', 'Élégance et fraîcheur avec ces boucles d’oreilles ornées de pierres bleues, parfaites pour toutes les occasions.', 30000.00),
('Boucles d’oreilles pierres marron', '9.jpg', 'Un style naturel et raffiné avec ces boucles d’oreilles aux pierres marron, parfaites pour sublimer votre tenue.', 30000.00);
