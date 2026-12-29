-- Ora 3 - tipuri proprii, pattern matching
--
-- ghci -W ora3.hs   (cu -W va avertizeaza daca ati uitat un caz)
-- apoi  teste
-- unde e -1 aveti de completat

-- Magazinul capata forma: ce e un produs, cum livram, cum plateste clientul
-- Tipurile de aici le folosim pana la factura de la ora 6

-- ===== exemple de la tabla =====

data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq)

-- deriving Show: ca GHCi sa stie sa afiseze valorile
data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving Show

data Livrare
  = Ridicare      -- din magazin
  | Curier Double -- greutatea, in kg
  | Marfa Int     -- numarul de paleti
  deriving Show

data Plata = Numerar | Card | Rate Int
  deriving Show

ciocan :: Produs
ciocan = Produs "Ciocan" 45.5 12 Scule

surubelnita :: Produs
surubelnita = Produs "Surubelnita" 19.9 40 Scule

-- copie cu alt pret, ciocan ramane cum era
ciocanRedus :: Produs
ciocanRedus = ciocan { pret = 39.9 }

-- un caz pe varianta; la Curier, | inseamna "daca" (garzi)
costLivrare :: Livrare -> Double
costLivrare Ridicare = 0
costLivrare (Curier kg)
  | kg <= 5   = 20
  | otherwise = 20 + 3 * (kg - 5)
costLivrare (Marfa n) = 150 * fromIntegral n 

-- ===== EXERCITII =====

-- 1. Tipul Comanda: client (String), articole ([Produs]), livrare, plata
--    Apoi comanda Anei: un ciocan si o surubelnita, curier 3 kg, card
--    Decomentati si completati, apoi decomentati si ultimul rand din teste

data Comanda = Comanda
  { client   :: String,
    articole :: [Produs],
    livrare  :: Livrare,
    plata    :: Plata
  } deriving Show

comandaAna :: Comanda
comandaAna = Comanda "Ana" [ciocan, surubelnita] (Curier 3) Card

-- 2. Cat costa plata, pentru o comanda de valoare total (o ecuatie pe varianta):
--      Numerar -> 0
--      Card    -> 1% comision
--      Rate n  -> pana la 3 rate 0, peste 3 rate 1% pe fiecare rata
--                 (cu garzi, ca la Curier)

costPlata :: Plata -> Double -> Double
costPlata Numerar _ = 0
costPlata Card total = total * 1 / 100
costPlata (Rate n) total
  | n <= 3    = 0
  | otherwise = total * fromIntegral n / 100
costPlata Voucher _ = 0

-- 3. Adaugati Voucher la Plata si dati  :r  Ce warning apare?
--    Reparati-l in costPlata (voucherul nu costa nimic)

-- 4 (bonus). Marfa: 150 lei pe palet. Completati ultima ecuatie din costLivrare


-- ===== teste =====
main :: IO ()
main = teste

teste :: IO ()
teste = do
  verifica "costLivrare Ridicare" (costLivrare Ridicare) 0
  verifica "costLivrare (Curier 10)" (costLivrare (Curier 10)) 35
  verifica "costPlata Numerar 1000" (costPlata Numerar 1000) 0
  verifica "costPlata Card 1000" (costPlata Card 1000) 10
  verifica "costPlata (Rate 3) 1000" (costPlata (Rate 3) 1000) 0
  verifica "costPlata (Rate 6) 1000" (costPlata (Rate 6) 1000) 60
  verifica "bonus: costLivrare (Marfa 2)" (costLivrare (Marfa 2)) 300
  -- verifica "client comandaAna" (client comandaAna) "Ana"

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
