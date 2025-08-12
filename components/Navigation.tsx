import { motion } from 'motion/react';
import { Button } from './ui/button';
import { Card } from './ui/card';
import { 
  BookOpen, 
  Hash, 
  Shapes, 
  Palette, 
  Music, 
  Settings,
  Lock
} from 'lucide-react';

interface NavigationProps {
  onModuleSelect: (module: string) => void;
  onParentZone: () => void;
}

export const Navigation = ({ onModuleSelect, onParentZone }: NavigationProps) => {
  const modules = [
    { 
      id: 'alphabet', 
      name: 'ABCs', 
      icon: BookOpen, 
      color: 'bg-red-400',
      description: 'Learn the Alphabet'
    },
    { 
      id: 'numbers', 
      name: '123s', 
      icon: Hash, 
      color: 'bg-blue-400',
      description: 'Count and Numbers'
    },
    { 
      id: 'shapes', 
      name: 'Shapes', 
      icon: Shapes, 
      color: 'bg-green-400',
      description: 'Circles, Squares & More'
    },
    { 
      id: 'colors', 
      name: 'Colors', 
      icon: Palette, 
      color: 'bg-yellow-400',
      description: 'Rainbow of Colors'
    },
    { 
      id: 'music', 
      name: 'Music', 
      icon: Music, 
      color: 'bg-purple-400',
      description: 'Songs and Sounds'
    },
    { 
      id: 'games', 
      name: 'Games', 
      icon: Settings, 
      color: 'bg-pink-400',
      description: 'Fun Activities'
    }
  ];

  return (
    <div className="p-6 space-y-6">
      <motion.div
        initial={{ opacity: 0, y: -20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ duration: 0.6 }}
        className="text-center"
      >
        <h1 className="text-4xl mb-2">🌟 Learning Adventure 🌟</h1>
        <p className="text-xl text-muted-foreground">Choose your adventure!</p>
      </motion.div>

      <div className="grid grid-cols-2 md:grid-cols-3 gap-4 max-w-4xl mx-auto">
        {modules.map((module, index) => {
          const IconComponent = module.icon;
          return (
            <motion.div
              key={module.id}
              initial={{ opacity: 0, scale: 0.8 }}
              animate={{ opacity: 1, scale: 1 }}
              transition={{ 
                duration: 0.5, 
                delay: index * 0.1,
                type: "spring",
                stiffness: 260,
                damping: 20
              }}
            >
              <Card 
                className={`${module.color} border-0 shadow-lg hover:shadow-xl transition-all duration-300 cursor-pointer overflow-hidden`}
                onClick={() => onModuleSelect(module.id)}
              >
                <motion.div
                  className="p-6 text-center text-white"
                  whileHover={{ scale: 1.05 }}
                  whileTap={{ scale: 0.95 }}
                  animate={{ 
                    y: [0, -2, 0],
                  }}
                  transition={{ 
                    duration: 2 + index * 0.2, 
                    repeat: Infinity,
                    ease: "easeInOut"
                  }}
                >
                  <motion.div
                    animate={{ 
                      rotate: [0, 5, -5, 0],
                      scale: [1, 1.1, 1]
                    }}
                    transition={{ 
                      duration: 3, 
                      repeat: Infinity,
                      delay: index * 0.3
                    }}
                    className="flex justify-center mb-3"
                  >
                    <IconComponent size={48} />
                  </motion.div>
                  <h3 className="text-2xl mb-2">{module.name}</h3>
                  <p className="text-sm opacity-90">{module.description}</p>
                </motion.div>
              </Card>
            </motion.div>
          );
        })}
      </div>

      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.8, duration: 0.5 }}
        className="flex justify-center mt-8"
      >
        <Button
          onClick={onParentZone}
          variant="outline"
          className="bg-gray-100 hover:bg-gray-200 text-gray-700 border-2 border-gray-300"
        >
          <Lock className="w-4 h-4 mr-2" />
          Parent Zone
        </Button>
      </motion.div>
    </div>
  );
};