import Typography from '../atoms/Typography';
import Button from '../atoms/Button';

const HeroSection = () => {
  return (
    <div className="text-center py-20 px-4">
      <div className="max-w-4xl mx-auto">
        <Typography 
          variant="h1" 
          className="mb-6 bg-gradient-to-r from-primary-600 to-purple-600 bg-clip-text text-transparent"
        >
          Morpheus Boiler Plate React - NestJs
        </Typography>
        
        <Typography 
          variant="body" 
          className="text-xl text-gray-600 mb-8 max-w-2xl mx-auto leading-relaxed"
        >
          A modern, scalable full-stack boilerplate with React frontend, 
          NestJS backend, and Docker containerization. Built with industry 
          best practices and atomic design principles.
        </Typography>
        
        <div className="flex flex-col sm:flex-row gap-4 justify-center">
          <Button size="lg" className="shadow-lg">
            Get Started
          </Button>
          <Button variant="outline" size="lg">
            View Documentation
          </Button>
        </div>
        
        <div className="mt-12 grid grid-cols-1 md:grid-cols-3 gap-8 max-w-3xl mx-auto">
          <div className="text-center">
            <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mx-auto mb-4">
              ⚛️
            </div>
            <Typography variant="h6" className="mb-2">React + Vite</Typography>
            <Typography variant="caption">Modern frontend with atomic design</Typography>
          </div>
          
          <div className="text-center">
            <div className="w-12 h-12 bg-red-100 rounded-lg flex items-center justify-center mx-auto mb-4">
              🚀
            </div>
            <Typography variant="h6" className="mb-2">NestJS</Typography>
            <Typography variant="caption">Scalable backend architecture</Typography>
          </div>
          
          <div className="text-center">
            <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mx-auto mb-4">
              🐳
            </div>
            <Typography variant="h6" className="mb-2">Docker Ready</Typography>
            <Typography variant="caption">Containerized development</Typography>
          </div>
        </div>
      </div>
    </div>
  );
};

export default HeroSection;