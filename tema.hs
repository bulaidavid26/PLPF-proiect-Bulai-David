import Data.List (find)

-- Definirea tipului Articol
data Articol = Articol
    { nume :: String
    , pret :: Double
    , cantitate :: Int
    } deriving (Show, Eq)

-- Lista articolelor din cos
articole :: [Articol]
articole =
    [ Articol "Ciocan" 45.5 2
    , Articol "Bormasina" 389 1
    , Articol "Surubelnita" 20 3
    ]

-- H1. Numele articolelor cu pretul peste 40 lei
articoleScumpe :: [Articol] -> [String]
articoleScumpe lista =
    [nume a | a <- lista, pret a > 40]

-- H2. Aplicarea reducerii de 10%
totalDupaReducere :: Double -> Double
totalDupaReducere total
    | total > 500 = total * 0.9
    | otherwise   = total

-- H3. Cautarea unui articol dupa nume
cautaArticol :: String -> [Articol] -> Maybe Articol
cautaArticol n lista =
    find (\a -> nume a == n) lista

-- Bonus. Calcularea totalului cosului
totalCos :: [Articol] -> Double
totalCos lista =
    sum [pret a * fromIntegral (cantitate a)
         | a <- lista]

-- Program principal
main :: IO ()
main = do
    putStrLn "H1. Articole cu pretul peste 40 lei:"
    print (articoleScumpe articole)

    putStrLn "H2. Total dupa reducere:"
    print (totalDupaReducere (totalCos articole))
    print (totalDupaReducere 100)

    putStrLn "H3. Cautare Ciocan:"
    print (cautaArticol "Ciocan" articole)

    putStrLn "H3. Cautare Furtun:"
    print (cautaArticol "Furtun" articole)

    putStrLn "Bonus. Totalul cosului:"
    print (totalCos articole)