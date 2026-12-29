-- Ora 2 - liste construite; paginare cu take, drop, zip
--
-- ghci ora2.hs  si  teste
-- unde e TODO aveti de completat

-- [ ce dam | de unde luam, conditii ] - ca map si filter intr-o singura expresie
-- Apoi impartim produsele pe pagini si le numerotam, ca un magazin online

import Data.List (sortOn)

-- ===== de la orele trecute =====

data Categorie = Scule | Electrice | Gradina
  deriving (Show, Eq)

data Produs = Produs
  { nume      :: String,
    pret      :: Double,
    stoc      :: Int,
    categorie :: Categorie
  } deriving Show

ciocan, bormasina, furtun, surubelnita :: Produs
ciocan      = Produs "Ciocan"      45.5 12 Scule
bormasina   = Produs "Bormasina"   389   3 Electrice
furtun      = Produs "Furtun"      79    0 Gradina
surubelnita = Produs "Surubelnita" 19.9 40 Scule

produse :: [Produs]
produse = [ciocan, bormasina, furtun, surubelnita]

-- ===== exemple de la tabla =====

-- x ia pe rand fiecare valoare; dupa virgula: conditia
preturiMici :: [Double]
preturiMici = [pret p | p <- produse, pret p < 50]

-- pentru exercitiul 4
culori :: [String]
culori = ["verde", "negru"]

lungimi :: [Int]
lungimi = [10, 20]

-- take n: primele n;  drop n: fara primele n
primaPagina :: [String]
primaPagina = map nume (take 2 produse)

-- zip lipeste doua liste; se opreste la cea mai scurta
numeCuIndex :: [(Int, String)]
numeCuIndex = zip [1 ..] (map nume produse)

-- ===== EXERCITII =====

-- 1. Numele sculelor care au stoc: doua conditii, despartite prin virgula
sculeInStoc :: [String]
sculeInStoc =
  [nume p | p <- produse, categorie p == Scule, stoc p > 0]

-- 2. Toate variantele de furtun: fiecare culoare cu fiecare lungime
--    "verde 10m", "verde 20m", ...   hint: doua <- si show
variante :: [String]
variante =
  [c ++ " " ++ show l ++ "m" | c <- culori, l <- lungimi]

-- 3. Pagina k, cu n elemente pe pagina (k incepe de la 1)
--    hint: sarim peste (k - 1) * n, apoi luam n
pagina :: Int -> Int -> [a] -> [a]
pagina k n xs = take n (drop ((k - 1) * n) xs)

-- 4. Numeroteaza o lista de nume: "1. Ciocan", "2. Furtun", ...
--    hint: zip [1 ..] si o lista construita
numerotate :: [String] -> [String]
numerotate xs =
  [show i ++ ". " ++ n | (i, n) <- zip [1 ..] xs]

-- Bonus: primele n cele mai scumpe produse (doar numele)
--    hint: sortOn pret, reverse, take
celeMaiScumpe :: Int -> [Produs] -> [String]
celeMaiScumpe n ps =
  map nume (take n (reverse (sortOn pret ps)))

-- ===== teste =====
main :: IO ()
main = teste

teste :: IO ()
teste = do
  verifica "preturiMici" preturiMici [45.5, 19.9]
  verifica "sculeInStoc" sculeInStoc ["Ciocan", "Surubelnita"]
  verifica "variante" variante ["verde 10m", "verde 20m", "negru 10m", "negru 20m"]
  verifica "primaPagina" primaPagina ["Ciocan", "Bormasina"]
  verifica "pagina 1 2" (map nume (pagina 1 2 produse)) ["Ciocan", "Bormasina"]
  verifica "pagina 2 2" (map nume (pagina 2 2 produse)) ["Furtun", "Surubelnita"]
  verifica "pagina 3 2" (map nume (pagina 3 2 produse)) []
  verifica "numerotate" (numerotate ["Ciocan", "Furtun"]) ["1. Ciocan", "2. Furtun"]
  verifica "bonus: celeMaiScumpe 2 produse" (celeMaiScumpe 2 produse) ["Bormasina", "Furtun"]

-- doar pentru teste, nu e nevoie sa o modificati
verifica :: (Eq a, Show a) => String -> a -> a -> IO ()
verifica nume primit asteptat
  | primit == asteptat = putStrLn ("OK      " ++ nume)
  | otherwise = putStrLn ("GRESIT  " ++ nume ++ ": am primit " ++ show primit
                          ++ ", asteptam " ++ show asteptat)
