import Typography from '../atoms/Typography';

const Logo = ({ size = 'md' }) => {
  const sizes = {
    sm: { container: 'text-lg', accent: 'text-primary-600' },
    md: { container: 'text-xl', accent: 'text-primary-600' },
    lg: { container: 'text-2xl', accent: 'text-primary-600' },
  };

  return (
    <div className="flex items-center space-x-2">
      <div className={`font-bold ${sizes[size].container}`}>
        <span className={sizes[size].accent}>Morpheus</span>
        <span className="text-gray-900"> Boilerplate</span>
      </div>
    </div>
  );
};

export default Logo;