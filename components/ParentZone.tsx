import { motion } from 'motion/react';
import { useState, useEffect } from 'react';
import { Button } from './ui/button';
import { Card } from './ui/card';
import { Input } from './ui/input';
import { ChevronLeft, Lock, Unlock, User, TrendingUp, Settings, Eye, EyeOff } from 'lucide-react';
import { Alert, AlertDescription } from './ui/alert';

interface ParentZoneProps {
  onBack: () => void;
}

export const ParentZone = ({ onBack }: ParentZoneProps) => {
  const [isAuthenticated, setIsAuthenticated] = useState(false);
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [error, setError] = useState('');
  
  // Mock progress data
  const [progressData] = useState({
    totalTimeSpent: 45, // minutes
    modulesCompleted: 3,
    favoritesModule: 'Alphabet',
    completionRates: {
      alphabet: 85,
      numbers: 60,
      shapes: 40,
      colors: 70,
      music: 20,
      games: 30
    },
    recentActivity: [
      { date: '2025-01-10', module: 'Alphabet', timeSpent: 15 },
      { date: '2025-01-09', module: 'Numbers', timeSpent: 12 },
      { date: '2025-01-08', module: 'Colors', timeSpent: 18 }
    ]
  });

  const handleLogin = () => {
    // Simple password check (in real app, this would be more secure)
    if (password === 'parent123') {
      setIsAuthenticated(true);
      setError('');
      
      // Store in localStorage for demo
      localStorage.setItem('parentZoneAccess', 'true');
    } else {
      setError('Incorrect password. Try "parent123" for demo.');
    }
  };

  const handleLogout = () => {
    setIsAuthenticated(false);
    setPassword('');
    localStorage.removeItem('parentZoneAccess');
  };

  useEffect(() => {
    // Check if already authenticated
    const hasAccess = localStorage.getItem('parentZoneAccess');
    if (hasAccess === 'true') {
      setIsAuthenticated(true);
    }
  }, []);

  if (!isAuthenticated) {
    return (
      <div className="p-6 space-y-6">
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
          <h2 className="text-3xl">🔒 Parent Zone</h2>
          <div className="w-20"></div>
        </motion.div>

        <motion.div
          initial={{ opacity: 0, scale: 0.9 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ delay: 0.2 }}
          className="max-w-md mx-auto"
        >
          <Card className="p-8 shadow-2xl border-2 border-gray-200">
            <div className="text-center mb-6">
              <motion.div
                animate={{ rotate: [0, 10, -10, 0] }}
                transition={{ duration: 2, repeat: Infinity }}
                className="inline-block text-6xl mb-4"
              >
                <Lock className="w-16 h-16 text-gray-600 mx-auto" />
              </motion.div>
              <h3 className="text-2xl mb-2">Parent Authentication</h3>
              <p className="text-gray-600">Enter your password to access progress and settings</p>
            </div>

            <div className="space-y-4">
              <div className="relative">
                <Input
                  type={showPassword ? "text" : "password"}
                  placeholder="Enter parent password"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  onKeyPress={(e) => e.key === 'Enter' && handleLogin()}
                  className="pr-12"
                />
                <Button
                  type="button"
                  variant="ghost"
                  size="sm"
                  className="absolute right-2 top-1/2 transform -translate-y-1/2 h-8 w-8 p-0"
                  onClick={() => setShowPassword(!showPassword)}
                >
                  {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                </Button>
              </div>

              {error && (
                <Alert className="border-red-200 bg-red-50">
                  <AlertDescription className="text-red-700">
                    {error}
                  </AlertDescription>
                </Alert>
              )}

              <Button 
                onClick={handleLogin}
                className="w-full bg-blue-600 hover:bg-blue-700"
                size="lg"
              >
                <Unlock className="w-4 h-4 mr-2" />
                Access Parent Zone
              </Button>

              <div className="text-center text-sm text-gray-500 mt-4">
                <p>Demo password: <code className="bg-gray-100 px-2 py-1 rounded">parent123</code></p>
              </div>
            </div>
          </Card>
        </motion.div>
      </div>
    );
  }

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
          Back to App
        </Button>
        <h2 className="text-3xl">👨‍👩‍👧‍👦 Parent Dashboard</h2>
        <Button 
          onClick={handleLogout}
          variant="outline"
          className="text-red-600 border-red-200 hover:bg-red-50"
        >
          <Lock className="w-4 h-4 mr-2" />
          Logout
        </Button>
      </motion.div>

      {/* Stats Overview */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.1 }}
        className="grid grid-cols-1 md:grid-cols-4 gap-4"
      >
        <Card className="p-6 bg-gradient-to-r from-blue-500 to-blue-600 text-white">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-blue-100">Total Time</p>
              <p className="text-2xl">{progressData.totalTimeSpent}m</p>
            </div>
            <TrendingUp className="w-8 h-8 text-blue-200" />
          </div>
        </Card>

        <Card className="p-6 bg-gradient-to-r from-green-500 to-green-600 text-white">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-green-100">Modules Done</p>
              <p className="text-2xl">{progressData.modulesCompleted}/6</p>
            </div>
            <User className="w-8 h-8 text-green-200" />
          </div>
        </Card>

        <Card className="p-6 bg-gradient-to-r from-purple-500 to-purple-600 text-white">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-purple-100">Favorite</p>
              <p className="text-xl">{progressData.favoritesModule}</p>
            </div>
            <motion.div
              animate={{ rotate: 360 }}
              transition={{ duration: 3, repeat: Infinity, ease: "linear" }}
            >
              <Settings className="w-8 h-8 text-purple-200" />
            </motion.div>
          </div>
        </Card>

        <Card className="p-6 bg-gradient-to-r from-orange-500 to-orange-600 text-white">
          <div className="flex items-center justify-between">
            <div>
              <p className="text-orange-100">Average Score</p>
              <p className="text-2xl">
                {Math.round(Object.values(progressData.completionRates).reduce((a, b) => a + b, 0) / 6)}%
              </p>
            </div>
            <TrendingUp className="w-8 h-8 text-orange-200" />
          </div>
        </Card>
      </motion.div>

      {/* Progress by Module */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.2 }}
      >
        <Card className="p-6">
          <h3 className="text-xl mb-4">Learning Progress</h3>
          <div className="space-y-4">
            {Object.entries(progressData.completionRates).map(([module, progress], index) => (
              <motion.div
                key={module}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.3 + index * 0.1 }}
                className="flex items-center justify-between"
              >
                <div className="flex-1">
                  <div className="flex justify-between mb-1">
                    <span className="capitalize">{module}</span>
                    <span>{progress}%</span>
                  </div>
                  <div className="w-full bg-gray-200 rounded-full h-3">
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: `${progress}%` }}
                      transition={{ delay: 0.5 + index * 0.1, duration: 1, ease: "easeOut" }}
                      className={`h-3 rounded-full ${
                        progress >= 80 ? 'bg-green-500' :
                        progress >= 60 ? 'bg-yellow-500' :
                        progress >= 40 ? 'bg-orange-500' : 'bg-red-500'
                      }`}
                    />
                  </div>
                </div>
              </motion.div>
            ))}
          </div>
        </Card>
      </motion.div>

      {/* Recent Activity */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 0.3 }}
      >
        <Card className="p-6">
          <h3 className="text-xl mb-4">Recent Activity</h3>
          <div className="space-y-3">
            {progressData.recentActivity.map((activity, index) => (
              <motion.div
                key={index}
                initial={{ opacity: 0, x: -20 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.4 + index * 0.1 }}
                className="flex items-center justify-between p-3 bg-gray-50 rounded-lg"
              >
                <div>
                  <p className="font-medium">{activity.module}</p>
                  <p className="text-sm text-gray-600">{activity.date}</p>
                </div>
                <div className="text-right">
                  <p className="text-sm text-gray-600">{activity.timeSpent} minutes</p>
                </div>
              </motion.div>
            ))}
          </div>
        </Card>
      </motion.div>

      {/* Safety Notice */}
      <motion.div
        initial={{ opacity: 0 }}
        animate={{ opacity: 1 }}
        transition={{ delay: 0.4 }}
      >
        <Alert className="border-green-200 bg-green-50">
          <AlertDescription className="text-green-700">
            <strong>Privacy & Safety:</strong> This app does not collect any personal data and is completely ad-free. 
            All progress is stored locally on your device.
          </AlertDescription>
        </Alert>
      </motion.div>
    </div>
  );
};