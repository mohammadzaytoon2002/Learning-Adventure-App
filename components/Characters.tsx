import { motion } from 'motion/react';
import { useState } from 'react';

export const FriendlyBear = ({ className = "", onClick }: { className?: string; onClick?: () => void }) => {
  const [isHovered, setIsHovered] = useState(false);

  return (
    <motion.div
      className={`cursor-pointer ${className}`}
      onClick={onClick}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      whileHover={{ scale: 1.1 }}
      whileTap={{ scale: 0.95 }}
      animate={isHovered ? { rotate: [0, -5, 5, 0] } : {}}
      transition={{ duration: 0.5 }}
    >
      <svg viewBox="0 0 200 200" className="w-full h-full">
        {/* Bear body */}
        <motion.circle
          cx="100"
          cy="120"
          r="60"
          fill="#F6AD55"
          animate={{ scale: [1, 1.02, 1] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        
        {/* Bear head */}
        <motion.circle
          cx="100"
          cy="70"
          r="45"
          fill="#F6AD55"
          animate={{ y: [0, -2, 0] }}
          transition={{ duration: 3, repeat: Infinity }}
        />
        
        {/* Ears */}
        <circle cx="75" cy="35" r="18" fill="#E2A86B" />
        <circle cx="125" cy="35" r="18" fill="#E2A86B" />
        <circle cx="75" cy="35" r="12" fill="#D69844" />
        <circle cx="125" cy="35" r="12" fill="#D69844" />
        
        {/* Eyes */}
        <motion.circle
          cx="88"
          cy="65"
          r="8"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 3, repeat: Infinity }}
        />
        <motion.circle
          cx="112"
          cy="65"
          r="8"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 3, repeat: Infinity }}
        />
        
        {/* Eye highlights */}
        <circle cx="90" cy="62" r="3" fill="white" />
        <circle cx="114" cy="62" r="3" fill="white" />
        
        {/* Nose */}
        <ellipse cx="100" cy="78" rx="6" ry="4" fill="#2D3748" />
        
        {/* Mouth */}
        <motion.path
          d="M 90 88 Q 100 96 110 88"
          stroke="#2D3748"
          strokeWidth="3"
          fill="none"
          strokeLinecap="round"
          animate={{ d: ["M 90 88 Q 100 96 110 88", "M 90 90 Q 100 98 110 90", "M 90 88 Q 100 96 110 88"] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        
        {/* Arms */}
        <motion.ellipse
          cx="60"
          cy="110"
          rx="15"
          ry="35"
          fill="#F6AD55"
          animate={{ rotate: [0, 10, 0] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        <motion.ellipse
          cx="140"
          cy="110"
          rx="15"
          ry="35"
          fill="#F6AD55"
          animate={{ rotate: [0, -10, 0] }}
          transition={{ duration: 2, repeat: Infinity, delay: 1 }}
        />
        
        {/* Paws */}
        <circle cx="60" cy="135" r="12" fill="#E2A86B" />
        <circle cx="140" cy="135" r="12" fill="#E2A86B" />
        
        {/* Legs */}
        <ellipse cx="80" cy="160" rx="12" ry="25" fill="#F6AD55" />
        <ellipse cx="120" cy="160" rx="12" ry="25" fill="#F6AD55" />
        
        {/* Feet */}
        <ellipse cx="80" cy="175" rx="15" ry="10" fill="#E2A86B" />
        <ellipse cx="120" cy="175" rx="15" ry="10" fill="#E2A86B" />
      </svg>
    </motion.div>
  );
};

export const HappyCat = ({ className = "", onClick }: { className?: string; onClick?: () => void }) => {
  const [isHovered, setIsHovered] = useState(false);

  return (
    <motion.div
      className={`cursor-pointer ${className}`}
      onClick={onClick}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      whileHover={{ scale: 1.1 }}
      whileTap={{ scale: 0.95 }}
    >
      <svg viewBox="0 0 200 200" className="w-full h-full">
        {/* Cat body */}
        <motion.ellipse
          cx="100"
          cy="130"
          rx="45"
          ry="55"
          fill="#9F7AEA"
          animate={{ scale: [1, 1.02, 1] }}
          transition={{ duration: 2.5, repeat: Infinity }}
        />
        
        {/* Cat head */}
        <motion.circle
          cx="100"
          cy="75"
          r="40"
          fill="#9F7AEA"
          animate={{ y: [0, -1, 0] }}
          transition={{ duration: 2.8, repeat: Infinity }}
        />
        
        {/* Ears */}
        <motion.polygon
          points="70,45 85,15 95,45"
          fill="#805AD5"
          animate={{ rotate: isHovered ? [0, -5, 0] : 0 }}
          transition={{ duration: 0.5 }}
        />
        <motion.polygon
          points="105,45 115,15 130,45"
          fill="#805AD5"
          animate={{ rotate: isHovered ? [0, 5, 0] : 0 }}
          transition={{ duration: 0.5 }}
        />
        
        {/* Inner ears */}
        <polygon points="75,40 82,25 88,40" fill="#D6BCFA" />
        <polygon points="112,40 118,25 125,40" fill="#D6BCFA" />
        
        {/* Eyes */}
        <motion.ellipse
          cx="88"
          cy="70"
          rx="10"
          ry="12"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 4, repeat: Infinity }}
        />
        <motion.ellipse
          cx="112"
          cy="70"
          rx="10"
          ry="12"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 4, repeat: Infinity }}
        />
        
        {/* Eye highlights */}
        <ellipse cx="90" cy="67" rx="3" ry="4" fill="white" />
        <ellipse cx="114" cy="67" rx="3" ry="4" fill="white" />
        
        {/* Nose */}
        <polygon points="100,78 95,85 105,85" fill="#E53E3E" />
        
        {/* Mouth */}
        <motion.path
          d="M 100 85 L 95 92 M 100 85 L 105 92"
          stroke="#2D3748"
          strokeWidth="2"
          strokeLinecap="round"
          animate={{ opacity: [1, 0.7, 1] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        
        {/* Whiskers */}
        <motion.g
          animate={{ x: [0, 1, 0] }}
          transition={{ duration: 3, repeat: Infinity }}
        >
          <line x1="60" y1="75" x2="80" y2="73" stroke="#2D3748" strokeWidth="2" />
          <line x1="60" y1="82" x2="80" y2="82" stroke="#2D3748" strokeWidth="2" />
          <line x1="120" y1="73" x2="140" y2="75" stroke="#2D3748" strokeWidth="2" />
          <line x1="120" y1="82" x2="140" y2="82" stroke="#2D3748" strokeWidth="2" />
        </motion.g>
        
        {/* Paws */}
        <ellipse cx="80" cy="170" rx="12" ry="8" fill="#805AD5" />
        <ellipse cx="120" cy="170" rx="12" ry="8" fill="#805AD5" />
        
        {/* Tail */}
        <motion.path
          d="M 55 140 Q 30 120 40 90"
          stroke="#9F7AEA"
          strokeWidth="20"
          fill="none"
          strokeLinecap="round"
          animate={{ d: ["M 55 140 Q 30 120 40 90", "M 55 140 Q 25 115 35 85", "M 55 140 Q 30 120 40 90"] }}
          transition={{ duration: 3, repeat: Infinity }}
        />
      </svg>
    </motion.div>
  );
};

export const CheerfulRabbit = ({ className = "", onClick }: { className?: string; onClick?: () => void }) => {
  return (
    <motion.div
      className={`cursor-pointer ${className}`}
      onClick={onClick}
      whileHover={{ scale: 1.1, rotate: [0, -2, 2, 0] }}
      whileTap={{ scale: 0.95 }}
    >
      <svg viewBox="0 0 200 200" className="w-full h-full">
        {/* Rabbit body */}
        <motion.ellipse
          cx="100"
          cy="140"
          rx="50"
          ry="45"
          fill="#48BB78"
          animate={{ scale: [1, 1.02, 1] }}
          transition={{ duration: 2.2, repeat: Infinity }}
        />
        
        {/* Rabbit head */}
        <motion.circle
          cx="100"
          cy="80"
          r="35"
          fill="#48BB78"
          animate={{ y: [0, -1.5, 0] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        
        {/* Long ears */}
        <motion.ellipse
          cx="85"
          cy="35"
          rx="8"
          ry="25"
          fill="#38A169"
          animate={{ rotate: [0, -5, 0] }}
          transition={{ duration: 2.5, repeat: Infinity }}
        />
        <motion.ellipse
          cx="115"
          cy="35"
          rx="8"
          ry="25"
          fill="#38A169"
          animate={{ rotate: [0, 5, 0] }}
          transition={{ duration: 2.5, repeat: Infinity, delay: 0.5 }}
        />
        
        {/* Inner ears */}
        <ellipse cx="85" cy="35" rx="4" ry="15" fill="#F687B3" />
        <ellipse cx="115" cy="35" rx="4" ry="15" fill="#F687B3" />
        
        {/* Eyes */}
        <motion.circle
          cx="92"
          cy="75"
          r="8"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 3.5, repeat: Infinity }}
        />
        <motion.circle
          cx="108"
          cy="75"
          r="8"
          fill="#2D3748"
          animate={{ scaleY: [1, 0.1, 1] }}
          transition={{ duration: 3.5, repeat: Infinity }}
        />
        
        {/* Eye highlights */}
        <circle cx="94" cy="72" r="3" fill="white" />
        <circle cx="110" cy="72" r="3" fill="white" />
        
        {/* Nose */}
        <motion.ellipse
          cx="100"
          cy="85"
          rx="3"
          ry="5"
          fill="#E53E3E"
          animate={{ scale: [1, 1.1, 1] }}
          transition={{ duration: 1.5, repeat: Infinity }}
        />
        
        {/* Mouth */}
        <motion.path
          d="M 100 90 L 95 95 M 100 90 L 105 95"
          stroke="#2D3748"
          strokeWidth="2"
          strokeLinecap="round"
          animate={{ y: [0, 1, 0] }}
          transition={{ duration: 2, repeat: Infinity }}
        />
        
        {/* Arms */}
        <ellipse cx="70" cy="125" rx="12" ry="25" fill="#48BB78" />
        <ellipse cx="130" cy="125" rx="12" ry="25" fill="#48BB78" />
        
        {/* Paws */}
        <circle cx="70" cy="145" r="10" fill="#38A169" />
        <circle cx="130" cy="145" r="10" fill="#38A169" />
        
        {/* Legs */}
        <ellipse cx="88" cy="170" rx="10" ry="20" fill="#48BB78" />
        <ellipse cx="112" cy="170" rx="10" ry="20" fill="#48BB78" />
        
        {/* Big feet */}
        <ellipse cx="88" cy="185" rx="18" ry="8" fill="#38A169" />
        <ellipse cx="112" cy="185" rx="18" ry="8" fill="#38A169" />
        
        {/* Cotton tail */}
        <motion.circle
          cx="100"
          cy="180"
          r="8"
          fill="white"
          animate={{ scale: [1, 1.2, 1] }}
          transition={{ duration: 1.8, repeat: Infinity }}
        />
      </svg>
    </motion.div>
  );
};