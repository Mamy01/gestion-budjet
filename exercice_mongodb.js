
// Connexion à la base de données
const db = db.getSiblingDB("bibliotheque");

// Création des collections
db.createCollection("livres");
db.createCollection("utilisateurs");

// Insertion de livres
db.livres.insertMany([
  { titre: "L'Étranger", auteur: "Albert Camus", annee: 1942, disponible: true },
  { titre: "1984", auteur: "George Orwell", annee: 1949, disponible: false },
  { titre: "Le Petit Prince", auteur: "Antoine de Saint-Exupéry", annee: 1943, disponible: true }
]);

// Insertion d'utilisateurs
db.utilisateurs.insertMany([
  { nom: "Dupont", prenom: "Jean", age: 25, emprunts: ["1984"] },
  { nom: "Martin", prenom: "Sophie", age: 30, emprunts: [] }
]);

// Affichage des livres et utilisateurs
print("=== Livres ===");
printjson(db.livres.find().toArray());

print("=== Utilisateurs ===");
printjson(db.utilisateurs.find().toArray());

// Exemple : rechercher les livres disponibles
print("=== Livres disponibles ===");
printjson(db.livres.find({ disponible: true }).toArray());

// Exemple : ajouter un emprunt à un utilisateur
db.utilisateurs.updateOne(
  { nom: "Martin" },
  { $push: { emprunts: "Le Petit Prince" } }
);

print("=== Utilisateurs après mise à jour ===");
printjson(db.utilisateurs.find().toArray());
