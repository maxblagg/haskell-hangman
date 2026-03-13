import Data.Char (toUpper)

loadWord :: IO String
loadWord = do
    rawContents <- readFile "hangman/word.txt"
    let contents = map toUpper rawContents
    return (head (lines contents))

wordChecker :: String -> String -> String
wordChecker guesses = map (\x -> if x `elem` guesses then x else '_')

runGUI :: String -> String -> IO ()
runGUI word guesses = do
    let emptyWord = wordChecker guesses word
    putStr "\x1b[2J\x1b[H"
    putStrLn "\x1b[1mWelcome to Hangman! The word can be set in the file 'hangman/word.txt'.\x1b[0m"
    putStrLn "_____________________________________________________"
    putStrLn ""
    putStr "\x1b[1;36m"
    putStrLn " _    _          _   _  _____ __  __          _   _ "
    putStrLn "| |  | |   /\\   | \\ | |/ ____|  \\/  |   /\\   | \\ | |"
    putStrLn "| |__| |  /  \\  |  \\| | |  __| \\  / |  /  \\  |  \\| |"
    putStrLn "|  __  | / /\\ \\ | . ` | | |_ | |\\/| | / /\\ \\ | . ` |"
    putStrLn "| |  | |/ ____ \\| |\\  | |__| | |  | |/ ____ \\| |\\  |"
    putStrLn "|_|  |_/_/    \\_\\_| \\_|\\_____|_|  |_/_/    \\_\\_| \\_|"
    putStr "\x1b[0m"
    putStrLn ""
    putStrLn "_____________________________________________________"
    putStrLn "|"
    putStrLn $ "| \x1b[1mWord: " ++ emptyWord ++ "\x1b[0m"
    putStrLn "|"

playGame :: String -> String -> Int -> IO ()
playGame word guesses guessnum = do
    runGUI word guesses
    putStrLn $ "| \x1b[1mGuesses: " ++ show guessnum ++ "\x1b[0m"
    putStrLn "|"
    putStr "| Enter your guess: "
    rawGuess <- getLine
    let guess = map toUpper rawGuess
    putStrLn "|"
    if guess == word
        then putStrLn $ "| Congratulations! You've guessed the word in " ++ show (guessnum + 1) ++ " guesses! \n|"
    else
        playGame word (guess ++ guesses) (guessnum + 1)

main :: IO ()
main = do
    word <- loadWord
    playGame word "" 0