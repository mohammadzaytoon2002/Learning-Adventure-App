import { motion } from 'motion/react';
import { useState } from 'react';
import { Button } from './ui/button';
import { Card } from './ui/card';
import { ChevronLeft, Volume2, Star, Plus, Minus } from 'lucide-react';
import { HappyCat } from './Characters';

interface NumbersModuleProps {
  onBack: () => void;
}

const numbers = [
  { number: 0, word: 'Zero', items: [] },
  { number: 1, word: 'One', items: ['🎈'] },
  { number: 2, word: 'Two', items: ['🍎', '🍎'] },
  { number: 3, word: 'Three', items: ['⭐', '⭐', '⭐'] },
  { number: 4, word: 'Four', items: ['🌸', '🌸', '🌸', '🌸'] },
  { number: 5, word: 'Five', items: ['🍊', '🍊', '🍊', '🍊', '🍊'] },
  { number: 6, word: 'Six', items: ['🦋', '🦋', '🦋', '🦋', '🦋', '🦋'] },
  { number: 7, word: 'Seven', items: ['🌺', '🌺', '🌺', '🌺', '🌺', '🌺', '🌺'] },
  { number: 8, word: 'Eight', items: ['🍓', '🍓', '🍓', '🍓', '🍓', '🍓', '🍓', '🍓'] },
  { number: 9, word: 'Nine', items: ['🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾'] },
  { number: 10, word: 'Ten', items: ['🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁'] }
];

export const NumbersModule = ({ onBack }: NumbersModuleProps) => {
  const [selectedNumber, setSelectedNumber] = useState<number | null>(null);
  const [countingMode, setCountingMode] = useState(false);
  const [currentCount, setCurrentCount] = useState(0);
  const [completedNumbers, setCompletedNumbers] = useState<Set<number>>(new Set());

  const handleNumberClick = (number: number) => {
    setSelectedNumber(number);
    setCompletedNumbers(prev => new Set([...prev, number]));
  };

  const playSound = () => {
    console.log('Playing sound for number:', selectedNumber);
  };

  const selectedNumberData = numbers.find(item => item.number === selectedNumber);

  const handleCountingIncrease = () => {
    if (currentCount < 10) {
      setCurrentCount(prev => prev + 1);
    }
  };

  const handleCountingDecrease = () => {
    if (currentCount > 0) {
      setCurrentCount(prev => prev - 1);
    }
  };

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
        <h2 className="text-3xl">🔢 Learn Numbers 🔢</h2>
        <div className="flex items-center text-amber-500">
          <Star className="w-5 h-5 mr-1" />
          <span>{completedNumbers.size}/11</span>
        </div>
      </motion.div>

      {/* Mode Toggle */}
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.2 }}
        className="flex justify-center space-x-4"
      >
        <Button
          onClick={() => setCountingMode(false)}
          variant={!countingMode ? "default" : "outline"}
          className={!countingMode ? "bg-blue-500 hover:bg-blue-600" : ""}
        >
          Number Cards
        </Button>
        <Button
          onClick={() => setCountingMode(true)}
          variant={countingMode ? "default" : "outline"}
          className={countingMode ? "bg-green-500 hover:bg-green-600" : ""}
        >
          Counting Game
        </Button>
      </motion.div>

      {/* Character Guide */}
      <motion.div
        initial={{ opacity: 0, scale: 0.8 }}
        animate={{ opacity: 1, scale: 1 }}
        transition={{ delay: 0.3 }}
        className="flex justify-center"
      >
        <div className="w-24 h-24">
          <HappyCat 
            onClick={() => {
              console.log('Let\'s count together!');
            }}
          />
        </div>
      </motion.div>

      {!countingMode ? (
        /* Number Cards Mode */
        <>
          <div className="grid grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-4 max-w-4xl mx-auto">
            {numbers.map((item, index) => (
              <motion.div
                key={item.number}
                initial={{ opacity: 0, scale: 0.5 }}
                animate={{ opacity: 1, scale: 1 }}
                transition={{ 
                  delay: index * 0.1,
                  type: "spring",
                  stiffness: 260,
                  damping: 20
                }}
              >
                <Card
                  className={`
                    p-4 cursor-pointer text-center transition-all duration-300 border-2 min-h-[120px]
                    ${completedNumbers.has(item.number)
                      ? 'bg-green-100 border-green-300 shadow-lg' 
                      : 'bg-white border-gray-200 hover:border-blue-300 hover:shadow-md'
                    }
                    ${selectedNumber === item.number ? 'ring-4 ring-blue-300 bg-blue-50' : ''}
                  `}
                  onClick={() => handleNumberClick(item.number)}
                >
                  <motion.div
                    whileHover={{ scale: 1.1 }}
                    whileTap={{ scale: 0.95 }}
                    animate={completedNumbers.has(item.number) ? {
                      y: [0, -5, 0]
                    } : {}}
                    transition={{ duration: 2, repeat: Infinity }}
                  >
                    <div className="text-3xl mb-2">{item.number}</div>
                    <div className="text-sm mb-2">{item.word}</div>
                    <div className="flex flex-wrap justify-center gap-1">
                      {item.items.slice(0, 5).map((emoji, i) => (
                        <motion.span
                          key={i}
                          initial={{ scale: 0 }}
                          animate={{ scale: 1 }}
                          transition={{ delay: i * 0.1 }}
                          className="text-lg"
                        >
                          {emoji}
                        </motion.span>
                      ))}
                      {item.items.length > 5 && <span className="text-sm">...</span>}
                    </div>
                  </motion.div>
                </Card>
              </motion.div>
            ))}
          </div>

          {/* Selected Number Detail */}
          {selectedNumberData && (
            <motion.div
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="fixed inset-x-4 bottom-4 md:relative md:inset-auto md:bottom-auto"
            >
              <Card className="bg-gradient-to-r from-green-400 to-blue-500 text-white p-6 mx-auto max-w-lg shadow-2xl border-0">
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
                    {selectedNumberData.number}
                  </motion.div>
                  
                  <h3 className="text-2xl mb-4">{selectedNumberData.word}</h3>
                  
                  <div className="grid grid-cols-5 gap-2 mb-6 max-w-xs mx-auto">
                    {selectedNumberData.items.map((emoji, i) => (
                      <motion.div
                        key={i}
                        initial={{ scale: 0, opacity: 0 }}
                        animate={{ scale: 1, opacity: 1 }}
                        transition={{ delay: i * 0.2 }}
                        className="text-3xl"
                      >
                        {emoji}
                      </motion.div>
                    ))}
                  </div>
                  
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
        </>
      ) : (
        /* Counting Game Mode */
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          className="max-w-2xl mx-auto"
        >
          <Card className="bg-gradient-to-r from-purple-400 to-pink-500 text-white p-8 text-center">
            <h3 className="text-3xl mb-6">Counting Game</h3>
            
            <motion.div
              key={currentCount}
              initial={{ scale: 0.5 }}
              animate={{ scale: 1 }}
              className="text-8xl mb-6"
            >
              {currentCount}
            </motion.div>

            <div className="grid grid-cols-5 gap-3 mb-8 max-w-md mx-auto">
              {Array.from({ length: currentCount }, (_, i) => (
                <motion.div
                  key={i}
                  initial={{ scale: 0, rotate: 180 }}
                  animate={{ scale: 1, rotate: 0 }}
                  transition={{ 
                    delay: i * 0.1,
                    type: "spring",
                    stiffness: 260,
                    damping: 20
                  }}
                  className="text-4xl"
                >
                  🌟
                </motion.div>
              ))}
            </div>

            <div className="flex justify-center space-x-6">
              <Button
                onClick={handleCountingDecrease}
                disabled={currentCount === 0}
                className="bg-red-500 hover:bg-red-600 text-white w-16 h-16 rounded-full"
                size="lg"
              >
                <Minus className="w-8 h-8" />
              </Button>
              
              <Button
                onClick={handleCountingIncrease}
                disabled={currentCount === 10}
                className="bg-green-500 hover:bg-green-600 text-white w-16 h-16 rounded-full"
                size="lg"
              >
                <Plus className="w-8 h-8" />
              </Button>
            </div>
          </Card>
        </motion.div>
      )}
    </div>
  );
};