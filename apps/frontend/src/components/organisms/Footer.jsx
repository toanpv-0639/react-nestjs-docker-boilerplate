import Logo from '../molecules/Logo';
import Typography from '../atoms/Typography';

const Footer = () => {
  return (
    <footer className="bg-gray-50 border-t border-gray-200">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          <div className="col-span-1 md:col-span-2">
            <Logo />
            <Typography variant="caption" className="mt-4 max-w-md">
              A modern full-stack boilerplate designed to accelerate your development 
              process with best practices and industry standards.
            </Typography>
          </div>
          
          <div>
            <Typography variant="h6" className="mb-4">
              Resources
            </Typography>
            <div className="space-y-2">
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                Documentation
              </a>
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                API Reference
              </a>
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                Examples
              </a>
            </div>
          </div>
          
          <div>
            <Typography variant="h6" className="mb-4">
              Community
            </Typography>
            <div className="space-y-2">
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                GitHub
              </a>
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                Issues
              </a>
              <a href="#" className="block text-sm text-gray-600 hover:text-gray-900">
                Discussions
              </a>
            </div>
          </div>
        </div>
        
        <div className="mt-8 pt-8 border-t border-gray-200">
          <Typography variant="caption" className="text-center">
            © 2024 Morpheus Boilerplate. Built with ❤️ for developers.
          </Typography>
        </div>
      </div>
    </footer>
  );
};

export default Footer;