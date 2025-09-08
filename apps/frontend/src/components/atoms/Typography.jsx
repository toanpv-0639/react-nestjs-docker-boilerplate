import { clsx } from 'clsx';

const Typography = ({ 
  variant = 'body', 
  children, 
  className, 
  as: Component = 'p',
  ...props 
}) => {
  const variants = {
    h1: 'text-4xl md:text-5xl font-bold text-gray-900',
    h2: 'text-3xl md:text-4xl font-bold text-gray-900',
    h3: 'text-2xl md:text-3xl font-semibold text-gray-900',
    h4: 'text-xl md:text-2xl font-semibold text-gray-900',
    h5: 'text-lg md:text-xl font-medium text-gray-900',
    h6: 'text-base md:text-lg font-medium text-gray-900',
    body: 'text-base text-gray-700',
    caption: 'text-sm text-gray-600',
    small: 'text-xs text-gray-500',
  };

  return (
    <Component
      className={clsx(variants[variant], className)}
      {...props}
    >
      {children}
    </Component>
  );
};

export default Typography;