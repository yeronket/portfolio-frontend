import { motion, useInView } from 'framer-motion';
import { useRef } from 'react';

const EXPERIENCES = [
  {
    role: 'Senior Full Stack Developer',
    company: 'Tech Solutions Inc.',
    period: '2023 - Present',
    description: 'Led a team of 4 developers to build a modern SaaS platform. Migrated legacy infrastructure to a scalable Next.js and Node.js microservices architecture, improving overall performance by 40%. Implemented CI/CD pipelines and established coding standards.',
    achievements: ['40% performance improvement', 'Led team of 4 developers', 'Microservices architecture'],
    color: 'from-blue-500 to-cyan-400',
    tag: 'Current'
  },
  {
    role: 'Frontend Engineer',
    company: 'Creative Studio',
    period: '2022 - 2023',
    description: 'Developed interactive web experiences and marketing sites for high-profile clients using React, Three.js, and GSAP. Ensured pixel-perfect designs and deep accessibility compliance. Collaborated with design team to create award-winning digital experiences.',
    achievements: ['Award-winning designs', '100% accessibility compliance', 'Interactive 3D experiences'],
    color: 'from-purple-500 to-pink-500',
    tag: null
  },
  {
    role: 'Junior Web Developer',
    company: 'StartUp Hub',
    period: '2021 - 2022',
    description: 'Assisted in the development of various internal tools and client-facing dashboards. Gained strong foundational skills in JavaScript, REST APIs, and responsive CSS. Contributed to the development of 5+ successful client projects.',
    achievements: ['5+ client projects', 'REST API integration', 'Responsive design expertise'],
    color: 'from-emerald-400 to-teal-500',
    tag: null
  },
];

const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: {
      staggerChildren: 0.2,
      delayChildren: 0.3,
    },
  },
};

const itemVariants = {
  hidden: { opacity: 0, x: -50, scale: 0.9 },
  visible: {
    opacity: 1,
    x: 0,
    scale: 1,
    transition: {
      duration: 0.8,
      ease: [0.25, 0.25, 0.25, 0.75],
    },
  },
};

const Experience = () => {
  const ref = useRef(null);
  const isInView = useInView(ref, { once: true, threshold: 0.2 });

  return (
    <section ref={ref} id="experience" className="section-padding bg-gradient-to-b from-[#0a0a0a] via-[#0f0f0f] to-[#0a0a0a] relative overflow-hidden">
      {/* Enhanced background effects */}
      <div className="absolute top-0 left-1/2 -translate-x-1/2 w-[800px] h-[600px] bg-gradient-to-br from-blue-600/8 via-indigo-600/5 to-transparent rounded-full blur-[140px] pointer-events-none animate-pulse" />
      <div className="absolute bottom-0 right-0 w-[600px] h-[600px] bg-gradient-to-tl from-purple-600/6 via-blue-600/4 to-transparent rounded-full blur-[120px] pointer-events-none" style={{ animationDelay: '2s' }} />

      <div className="section-container relative z-10">
        {/* Enhanced Header */}
        <motion.div
          initial={{ opacity: 0, y: -30 }}
          animate={isInView ? { opacity: 1, y: 0 } : {}}
          transition={{ duration: 0.8 }}
          className="section-header-spacing text-center"
        >
          {/* Section pill */}
          <motion.div 
            className="flex items-center justify-center gap-3 mb-8"
            initial={{ scale: 0, opacity: 0 }}
            animate={isInView ? { scale: 1, opacity: 1 } : {}}
            transition={{ duration: 0.6, delay: 0.2 }}
          >
            <motion.span 
              className="w-12 h-[3px] bg-gradient-to-r from-blue-500 via-indigo-500 to-cyan-500 rounded-full"
              initial={{ width: 0 }}
              animate={isInView ? { width: '3rem' } : {}}
              transition={{ duration: 1, delay: 0.5 }}
            />
            <span className="text-blue-400 font-black tracking-[0.2em] text-xs uppercase relative">
              Professional Journey
              <span className="absolute -bottom-1 left-0 w-full h-px bg-gradient-to-r from-blue-400 to-transparent"></span>
            </span>
            <motion.span 
              className="w-12 h-[3px] bg-gradient-to-l from-blue-500 via-indigo-500 to-cyan-500 rounded-full"
              initial={{ width: 0 }}
              animate={isInView ? { width: '3rem' } : {}}
              transition={{ duration: 1, delay: 0.5 }}
            />
          </motion.div>

          <motion.h2 
            className="text-4xl md:text-5xl lg:text-6xl font-black mb-6 md:mb-8 tracking-tight"
            initial={{ opacity: 0, y: 30 }}
            animate={isInView ? { opacity: 1, y: 0 } : {}}
            transition={{ duration: 0.8, delay: 0.3 }}
          >
            <span className="text-white">Professional</span>{' '}
            <span className="text-gradient-primary">Experience</span>
          </motion.h2>
          
          <motion.p 
            className="text-gray-400 text-base md:text-lg lg:text-xl font-medium max-w-3xl mx-auto leading-relaxed"
            initial={{ opacity: 0, y: 20 }}
            animate={isInView ? { opacity: 1, y: 0 } : {}}
            transition={{ duration: 0.8, delay: 0.5 }}
          >
            A timeline of my career growth, achievements, and key contributions
          </motion.p>
        </motion.div>

        {/* Enhanced Timeline */}
        <motion.div 
          className="relative border-l-2 border-gradient-to-b from-blue-500/30 via-indigo-500/30 to-purple-500/30 ml-6 space-y-16 md:space-y-20 lg:space-y-24"
          variants={containerVariants}
          initial="hidden"
          animate={isInView ? "visible" : "hidden"}
        >
          {EXPERIENCES.map((exp, index) => (
            <motion.div
              key={index}
              variants={itemVariants}
              className="relative pl-12"
            >
              {/* Enhanced Timeline node */}
              <motion.div 
                className={`absolute -left-[13px] top-8 w-6 h-6 rounded-full bg-gradient-to-br ${exp.color} ring-4 ring-[#0a0a0a] shadow-xl`}
                initial={{ scale: 0, rotate: -180 }}
                animate={isInView ? { scale: 1, rotate: 0 } : {}}
                transition={{ duration: 0.6, delay: 0.5 + index * 0.2, type: "spring" }}
              />

              {/* Enhanced Experience Card */}
              <motion.div 
                className="card-base card-hover group relative shadow-card"
                whileHover={{ scale: 1.02, y: -5 }}
              >
                {/* Gradient overlay */}
                <div className={`absolute inset-0 bg-gradient-to-br ${exp.color} opacity-0 group-hover:opacity-[0.03] transition-opacity duration-500 rounded-2xl`} />

                <div className="relative z-10">
                  {/* Header section */}
                  <div className="flex flex-col md:flex-row md:items-start justify-between gap-6 mb-8">
                    <div className="space-y-2">
                      <div className="flex items-center gap-3 flex-wrap">
                      <h3 className="text-xl md:text-2xl lg:text-3xl font-black text-white group-hover:text-blue-400 transition-colors">
                          {exp.role}
                        </h3>
                        {exp.tag && (
                          <motion.span 
                            className="px-3 py-1 text-xs font-black uppercase tracking-widest text-green-400 bg-green-400/10 border border-green-400/20 rounded-full"
                            animate={{ scale: [1, 1.05, 1] }}
                            transition={{ duration: 2, repeat: Infinity }}
                          >
                            {exp.tag}
                          </motion.span>
                        )}
                      </div>
                      <p className={`text-lg md:text-xl font-black text-transparent bg-clip-text bg-gradient-to-r ${exp.color}`}>
                        {exp.company}
                      </p>
                    </div>
                    <motion.span 
                      className="inline-flex items-center px-4 py-2 rounded-full border border-white/10 bg-white/5 text-sm font-black text-gray-400 whitespace-nowrap shrink-0 backdrop-blur-sm"
                      whileHover={{ scale: 1.05 }}
                    >
                      {exp.period}
                    </motion.span>
                  </div>

                  {/* Description */}
                  <p className="text-gray-400 leading-relaxed text-base md:text-lg font-medium mb-8">
                    {exp.description}
                  </p>

                  {/* Achievements */}
                  <div className="space-y-4">
                    <h4 className="text-sm font-black text-gray-300 uppercase tracking-widest">Key Achievements</h4>
                    <div className="grid md:grid-cols-3 gap-4">
                      {exp.achievements.map((achievement, i) => (
                        <motion.div
                          key={i}
                          className="flex items-center gap-2 text-sm text-gray-300 bg-white/5 px-3 py-2 rounded-lg border border-white/10"
                          whileHover={{ scale: 1.02, backgroundColor: 'rgba(255,255,255,0.1)' }}
                        >
                          <div className={`w-2 h-2 rounded-full bg-gradient-to-r ${exp.color}`} />
                          {achievement}
                        </motion.div>
                      ))}
                    </div>
                  </div>
                </div>
              </motion.div>
            </motion.div>
          ))}
        </motion.div>
      </div>
    </section>
  );
};

export default Experience;
