import { motion } from 'motion/react';
import { useState, useEffect } from 'react';
import { Button } from './ui/button';
import { Card } from './ui/card';
import { ChevronLeft, Volume2, Star } from 'lucide-react';
import { FriendlyBear } from './Characters';

interface AlphabetModuleProps {
  onBack: () => void;
}

const alphabet = [
  { letter: 'A', word: 'Apple', emoji: '🍎' },
  { letter: 'B', word: 'Ball', emoji: '⚽' },
  { letter: 'C', word: 'Cat', emoji: '🐱' },
  { letter: 'D', word: 'Dog', emoji: '🐶' },
  { letter: 'E', word: 'Elephant', emoji: '🐘' },
  { letter: 'F', word: 'Fish', emoji: '🐠' },
  { letter: 'G', word: 'Giraffe', emoji: '🦒' },
  { letter: 'H', word: 'House', emoji: '🏠' },
  { letter: 'I', word: 'Ice Cream', emoji: '🍦' },
  { letter: 'J', word: 'Juice', emoji: '🧃' },
  { letter: 'K', word: 'Kite', emoji: '🪁' },
  { letter: 'L', word: 'Lion', emoji: '🦁' },
  { letter: 'M', word: 'Moon', emoji: '🌙' },
  { letter: 'N', word: 'Nest', emoji: '🪺' },
  { letter: 'O', word: 'Orange', emoji: '🍊' },
  { letter: 'P', word: 'Pizza', emoji: '🍕' },
  { letter: 'Q', word: 'Queen', emoji: '👑' },
  { letter: 'R', word: 'Rainbow', emoji: '🌈' },
  { letter: 'S', word: 'Sun', emoji: '☀️' },
  { letter: 'T', word: 'Tree', emoji: '🌳' },
  { letter: 'U', word: 'Umbrella', emoji: '☂️' },
  { letter: 'V', word: 'Violin', emoji: '🎻' },
  { letter: 'W', word: 'Whale', emoji: '🐋' },
  { letter: 'X', word: 'Xylophone', emoji: '🎵' },
  { letter: 'Y', word: 'Yarn', emoji: '🧶' },
  { letter: 'Z', word: 'Zebra', emoji: '🦓' }
];

export const AlphabetModule = ({ onBack }: AlphabetModuleProps) => {
  const [selectedLetter, setSelectedLetter] = useState<string | null>(null);
  const [completedLetters, setCompletedLetters] = useState<Set<string>>(new Set());
  const [showCelebration, setShowCelebration] = useState(false);

  const handleLetterClick = (letter: string) => {
    setSelectedLetter(letter);
    
    // Mark as completed after viewing
    setTimeout(() => {
      setCompletedLetters(prev => new Set([...prev, letter]));
      if (completedLetters.size + 1 === alphabet.length) {
        setShowCelebration(true);
      }
    }, 2000);
  };

  const playSound = () => {
    // In a real app, this would play the letter sound
    console.log('Playing sound for:', selectedLetter);
  };

  const selectedLetterData = alphabet.find(item => item.letter === selectedLetter);

  return (
    <div className="p-6 space-y-6">
      {/* Header */}
      <motion.div
        initial={{ opacity: 0, y: -20 }}
        animate={{ opacity: 1, y: 0 }}
        className="flex items-center justify-between"
      >
        <Button 
          onClick={onBack}
          variant="outline"
          className="bg-white/80 hover:bg-white"
        >
          <ChevronLeft className="w-4 h-4 mr-2" />
          Back
        </Button>
        <h2 className="text-3xl">🔤 Learn the Alphabet 🔤</h2>
        <div className="flex items-center text-amber-500">
          <Star className="w-5 h-5 mr-1" />
          <span>{completedLetters.size}/26</span>
        </div>
      </motion.div>

      {/* Character Guide */}
      <motion.div
        initial={{ opacity: 0, scale: 0.8 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ delay: 0.2 }}
        className="flex justify-center"
      >
        <div className="w-24 h-24">
          <FriendlyBear 
            onClick={() => {
              // Character speaks encouragement
              console.log('Great job learning!');
            }}
          />
        </div>
      </motion.div>

      {/* Letter Grid */}
      <div className="grid grid-cols-4 md:grid-cols-6 lg:grid-cols-8 gap-3 max-w-5xl mx-auto">
        {alphabet.map((item, index) => (
          <motion.div
            key={item.letter}
            initial={{ opacity: 0, scale: 0.5 }}
            animate={{ opacity: 1, scale: 1 }}
            transition={{ 
              delay: index * 0.05,
              type: "spring",
              stiffness: 260,
              damping: 20
            }}
          >
            <Card
              className={`
                p-4 cursor-pointer text-center transition-all duration-300 border-2
                ${completedLetters.has(item.letter) 
                  ? 'bg-green-100 border-green-300 shadow-lg' 
                  : 'bg-white border-gray-200 hover:border-blue-300 hover:shadow-md'
                }
                ${selectedLetter === item.letter ? 'ring-4 ring-blue-300 bg-blue-50' : ''}
              `}
              onClick={() => handleLetterClick(item.letter)}
            >
              <motion.div
                whileHover={{ scale: 1.1 }}
                whileTap={{ scale: 0.95 }}
                animate={completedLetters.has(item.letter) ? {
                  rotate: [0, 5, -5, 0],
                  scale: [1, 1.05, 1]
                } : {}}
                transition={{ duration: 2, repeat: Infinity }}
              >
                <div className="text-2xl mb-1">{item.letter}</div>
                <div className="text-xl">{item.emoji}</div>
                {completedLetters.has(item.letter) && (
                  <motion.div
                    initial={{ scale: 0 }}
                    animate={{ scale: 1 }}
                    className="text-green-500 text-sm mt-1"
                  >
                    ✓
                  </motion.div>
                )}
              </motion.div>
            </Card>
          </motion.div>
        ))}
      </div>

      {/* Selected Letter Detail */}
      {selectedLetterData && (
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          className="fixed inset-x-4 bottom-4 md:relative md:inset-auto md:bottom-auto"
        >
          <Card className="bg-gradient-to-r from-blue-400 to-purple-500 text-white p-6 mx-auto max-w-md shadow-2xl border-0">
            <motion.div
              initial={{ scale: 0.8 }}
              animate={{ scale: 1 }}
              className="text-center"
            >
              <motion.div
                animate={{ 
                  scale: [1, 1.2, 1],
                  rotate: [0, 5, -5, 0]
                }}
                transition={{ duration: 2, repeat: Infinity }}
                className="text-6xl mb-4"
              >
                {selectedLetterData.letter}
              </motion.div>
              
              <motion.div
                animate={{ scale: [1, 1.1, 1] }}
                transition={{ duration: 1.5, repeat: Infinity }}
                className="text-4xl mb-2"
              >
                {selectedLetterData.emoji}
              </motion.div>
              
              <h3 className="text-2xl mb-4">{selectedLetterData.word}</h3>
              
              <Button
                onClick={playSound}
                className="bg-white/20 hover:bg-white/30 text-white border-white/30"
                size="lg"
              >
                <Volume2 className="w-5 h-5 mr-2" />
                Say It!
              </Button>
            </motion.div>
          </Card>
        </motion.div>
      )}

      {/* Celebration */}
      {showCelebration && (
        <motion.div
          initial={{ opacity: 0, scale: 0.5 }}
          animate={{ opacity: 1, scale: 1 }}
          className="fixed inset-0 bg-black/50 flex items-center justify-center z-50"
        >
          <Card className="bg-gradient-to-r from-yellow-400 to-orange-500 text-white p-8 text-center max-w-md mx-4">
            <motion.div
              animate={{ 
                scale: [1, 1.2, 1],
                rotate: [0, 360]
              }}
              transition={{ duration: 2, repeat: Infinity }}
              className="text-6xl mb-4"
            >
              🎉
            </motion.div>
            <h3 className="text-3xl mb-4">Amazing Work!</h3>
            <p className="text-xl mb-6">You learned all the letters!</p>
            <Button
              onClick={() => setShowCelebration(false)}
              className="bg-white text-orange-500 hover:bg-gray-100"
              size="lg"
            >
              Continue Learning!
            </Button>
          </Card>
        </motion.div>
      )}
    </div>
  );
};