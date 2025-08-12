import { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'motion/react';
import { Navigation } from './components/Navigation';
import { AlphabetModule } from './components/AlphabetModule';
import { NumbersModule } from './components/NumbersModule';
import { ParentZone } from './components/ParentZone';
import { Button } from './components/ui/button';
import { Volume2, VolumeX } from 'lucide-react';

type Screen = 'home' | 'alphabet' | 'numbers' | 'shapes' | 'colors' | 'music' | 'games' | 'parent';

export default function App() {
  const [currentScreen, setCurrentScreen] = useState<Screen>('home');
  const [isSoundEnabled, setIsSoundEnabled] = useState(true);
  const [isLoading, setIsLoading] = useState(true);

  // Simulate loading
  useEffect(() => {
    const timer = setTimeout(() => {
      setIsLoading(false);
    }, 2000);
    return () => clearTimeout(timer);
  }, []);

  const handleModuleSelect = (module: string) => {
    setCurrentScreen(module as Screen);
  };

  const handleBack = () => {
    setCurrentScreen('home');
  };

  const handleParentZone = () => {
    setCurrentScreen('parent');
  };

  const toggleSound = () => {
    setIsSoundEnabled(!isSoundEnabled);
  };

  // Loading screen
  if (isLoading) {
    return (
      <div className="size-full flex items-center justify-center bg-gradient-to-br from-blue-400 via-purple-500 to-pink-500">
        <motion.div
          initial={{ opacity: 0, scale: 0.5 }}
          animate={{ opacity: 1, scale: 1 }}
          className="text-center text-white"
        >
          <motion.div
            animate={{ 
              rotate: 360,
              scale: [1, 1.2, 1]
            }}
            transition={{ 
              rotate: { duration: 2, repeat: Infinity, ease: "linear" },
              scale: { duration: 1.5, repeat: Infinity }
            }}
            className="text-8xl mb-4"
          >
            🌟
          </motion.div>
          <motion.h1
            animate={{ y: [0, -10, 0] }}
            transition={{ duration: 2, repeat: Infinity }}
            className="text-4xl mb-2"
          >
            Learning Adventure
          </motion.h1>
          <motion.p
            animate={{ opacity: [0.5, 1, 0.5] }}
            transition={{ duration: 1.5, repeat: Infinity }}
            className="text-xl"
          >
            Getting ready for fun...
          </motion.p>
          
          {/* Loading progress */}
          <motion.div
            initial={{ width: 0 }}
            animate={{ width: "100%" }}
            transition={{ duration: 2, ease: "easeInOut" }}
            className="w-64 h-2 bg-white/30 rounded-full mt-6 mx-auto overflow-hidden"
          >
            <motion.div
              initial={{ x: "-100%" }}
              animate={{ x: "100%" }}
              transition={{ duration: 1, repeat: Infinity, ease: "easeInOut" }}
              className="h-full w-full bg-white rounded-full"
            />
          </motion.div>
        </motion.div>
      </div>
    );
  }

  return (
    <div className="size-full min-h-screen bg-gradient-to-br from-yellow-100 via-pink-100 to-blue-100 relative overflow-hidden">
      {/* Animated background elements */}
      <div className="absolute inset-0 overflow-hidden pointer-events-none">
        {[...Array(20)].map((_, i) => (
          <motion.div
            key={i}
            className="absolute text-4xl opacity-20"
            style={{
              left: `${Math.random() * 100}%`,
              top: `${Math.random() * 100}%`,
            }}
            animate={{
              y: [0, -20, 0],
              rotate: [0, 360],
              scale: [1, 1.2, 1]
            }}
            transition={{
              duration: 3 + Math.random() * 2,
              repeat: Infinity,
              delay: Math.random() * 2,
              ease: "easeInOut"
            }}
          >
            {['⭐', '🌟', '✨', '🎈', '🌈', '🦋', '🌸'][Math.floor(Math.random() * 7)]}
          </motion.div>
        ))}
      </div>

      {/* Sound toggle */}
      <motion.div
        initial={{ opacity: 0, x: 20 }}
        animate={{ opacity: 1, x: 0 }}
        transition={{ delay: 0.5 }}
        className="absolute top-4 right-4 z-50"
      >
        <Button
          onClick={toggleSound}
          variant="outline"
          size="sm"
          className="bg-white/80 hover:bg-white shadow-lg"
        >
          {isSoundEnabled ? (
            <Volume2 className="w-4 h-4" />
          ) : (
            <VolumeX className="w-4 h-4" />
          )}
        </Button>
      </motion.div>

      {/* Main content */}
      <AnimatePresence mode="wait">
        <motion.div
          key={currentScreen}
          initial={{ opacity: 0, x: 300 }}
          animate={{ opacity: 1, x: 0 }}
          exit={{ opacity: 0, x: -300 }}
          transition={{ 
            type: "spring",
            stiffness: 260,
            damping: 20,
            duration: 0.6
          }}
          className="size-full relative z-10"
        >
          {currentScreen === 'home' && (
            <Navigation 
              onModuleSelect={handleModuleSelect}
              onParentZone={handleParentZone}
            />
          )}
          
          {currentScreen === 'alphabet' && (
            <AlphabetModule onBack={handleBack} />
          )}
          
          {currentScreen === 'numbers' && (
            <NumbersModule onBack={handleBack} />
          )}
          
          {currentScreen === 'shapes' && (
            <div className="p-6">
              <motion.div
                initial={{ opacity: 0, scale: 0.8 }}
                animate={{ opacity: 1, scale: 1 }}
                className="text-center"
              >
                <h2 className="text-4xl mb-4">🔶 Shapes Module 🔶</h2>
                <p className="text-xl mb-6">Coming Soon!</p>
                <p className="text-lg text-gray-600 mb-8">Learn about circles, squares, triangles and more!</p>
                <Button onClick={handleBack} size="lg">
                  Back to Home
                </Button>
              </motion.div>
            </div>
          )}
          
          {currentScreen === 'colors' && (
            <div className="p-6">
              <motion.div
                initial={{ opacity: 0, scale: 0.8 }}
                animate={{ opacity: 1, scale: 1 }}
                className="text-center"
              >
                <h2 className="text-4xl mb-4">🌈 Colors Module 🌈</h2>
                <p className="text-xl mb-6">Coming Soon!</p>
                <p className="text-lg text-gray-600 mb-8">Discover the wonderful world of colors!</p>
                <Button onClick={handleBack} size="lg">
                  Back to Home
                </Button>
              </motion.div>
            </div>
          )}
          
          {currentScreen === 'music' && (
            <div className="p-6">
              <motion.div
                initial={{ opacity: 0, scale: 0.8 }}
                animate={{ opacity: 1, scale: 1 }}
                className="text-center"
              >
                <h2 className="text-4xl mb-4">🎵 Music Module 🎵</h2>
                <p className="text-xl mb-6">Coming Soon!</p>
                <p className="text-lg text-gray-600 mb-8">Make music and learn about sounds!</p>
                <Button onClick={handleBack} size="lg">
                  Back to Home
                </Button>
              </motion.div>
            </div>
          )}
          
          {currentScreen === 'games' && (
            <div className="p-6">
              <motion.div
                initial={{ opacity: 0, scale: 0.8 }}
                animate={{ opacity: 1, scale: 1 }}
                className="text-center"
              >
                <h2 className="text-4xl mb-4">🎮 Games Module 🎮</h2>
                <p className="text-xl mb-6">Coming Soon!</p>
                <p className="text-lg text-gray-600 mb-8">Fun educational games and activities!</p>
                <Button onClick={handleBack} size="lg">
                  Back to Home
                </Button>
              </motion.div>
            </div>
          )}
          
          {currentScreen === 'parent' && (
            <ParentZone onBack={handleBack} />
          )}
        </motion.div>
      </AnimatePresence>
    </div>
  );
}