// Ora 3 - tipuri proprii, pattern matching
//
// Copiati tot in https://www.typescriptlang.org/play si dati Run
// unde e -1 aveti de completat

// Magazinul capata forma: ce e un produs, cum livram, cum plateste clientul
// Tipurile de aici le folosim pana la factura de la ora 6

// ===== exemple de la tabla =====

type Categorie = "Scule" | "Electrice" | "Gradina";

type Produs = {
  readonly nume: string;
  readonly pret: number;
  readonly stoc: number;
  readonly categorie: Categorie;
};

// union discriminat: campul tip spune ce varianta avem
type Livrare =
  | { tip: "ridicare" }
  | { tip: "curier"; kg: number }
  | { tip: "marfa"; paleti: number };

type Plata =
  | { tip: "numerar" }
  | { tip: "card" }
  | { tip: "rate"; luni: number };

const ciocan: Produs = { nume: "Ciocan", pret: 45.5, stoc: 12, categorie: "Scule" };
const surubelnita: Produs = { nume: "Surubelnita", pret: 19.9, stoc: 40, categorie: "Scule" };

// copie cu alt pret, ciocan ramane cum era
const ciocanRedus: Produs = { ...ciocan, pret: 39.9 };
console.log(ciocan.pret, ciocanRedus.pret);

// un caz pe varianta; in fiecare case, TS stie ce campuri are l
function costLivrare(l: Livrare): number {
  switch (l.tip) {
    case "ridicare":
      return 0;
    case "curier":
      return l.kg <= 5 ? 20 : 20 + 3 * (l.kg - 5);
    case "marfa":
      return -1; // TODO: exercitiul 4
    default: {
      // daca uitati un caz, l nu mai e never si TS da eroare aici
      const _exhaustiv: never = l;
      return _exhaustiv;
    }
  }
}

// ===== EXERCITII =====

// 1. Tipul Comanda, toate campurile readonly: client (string),
//    articole (Produs[]), livrare (Livrare), plata (Plata)
//    Apoi comanda Anei: un ciocan si o surubelnita, curier 3 kg, card
//    Incercati si  comandaAna.client = "Ion";  Ce eroare primiti? La ce ne ajuta?
//    Decomentati si completati, apoi decomentati si ultimul rand din teste
// type Comanda = ...
//
// const comandaAna: Comanda = ...

// 2. Cat costa plata, cu switch exhaustiv (ca in costLivrare):
//      numerar -> 0
//      card    -> 1% comision
//      rate    -> pana la 3 rate 0, peste 3 rate 1% pe fiecare rata
function costPlata(p: Plata, total: number): number {
  return -1; // TODO
}

// 3. Adaugati  | { tip: "voucher" }  la Plata. Unde se supara compilatorul?
//    Reparati (voucherul nu costa nimic)

// 4 (bonus). Marfa: 150 lei pe palet. Completati cazul "marfa" din costLivrare

// ===== teste =====

verifica("costLivrare ridicare", costLivrare({ tip: "ridicare" }), 0);
verifica("costLivrare curier 10 kg", costLivrare({ tip: "curier", kg: 10 }), 35);
verifica("costPlata numerar 1000", costPlata({ tip: "numerar" }, 1000), 0);
verifica("costPlata card 1000", costPlata({ tip: "card" }, 1000), 10);
verifica("costPlata 3 rate 1000", costPlata({ tip: "rate", luni: 3 }, 1000), 0);
verifica("costPlata 6 rate 1000", costPlata({ tip: "rate", luni: 6 }, 1000), 60);
verifica("bonus: costLivrare marfa 2", costLivrare({ tip: "marfa", paleti: 2 }), 300);
// verifica("client comandaAna", comandaAna.client, "Ana");

// doar pentru teste, nu e nevoie sa o modificati
function verifica<T>(nume: string, primit: T, asteptat: T): void {
  const a = JSON.stringify(primit);
  const b = JSON.stringify(asteptat);
  console.log(a === b ? `OK      ${nume}` : `GRESIT  ${nume}: am primit ${a}, asteptam ${b}`);
}

export {}; // altfel numele de aici se pot bate cu cele din alte fisiere
