import React, { useEffect, useRef } from 'react';
import { animate, stagger } from 'animejs';
import * as THREE from 'three';

const species = [
  { name: 'Podocarpus', type: 'Flora', family: 'Podocarpaceae', color: '#A7D96B' },
  { name: 'Colibrí', type: 'Fauna', family: 'Trochilidae', color: '#6EC1E4' },
  { name: 'Rana andina', type: 'Fauna', family: 'Hylidae', color: '#4CAF50' },
];

function ThreeAccent() {
  const canvas = useRef(null);
  useEffect(() => {
    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(45, 1, 0.1, 100);
    const renderer = new THREE.WebGLRenderer({ canvas: canvas.current, alpha: true, antialias: true });
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    camera.position.z = 3.2;
    const geometry = new THREE.IcosahedronGeometry(1, 1);
    const material = new THREE.MeshBasicMaterial({ color: 0x4caf50, wireframe: true, transparent: true, opacity: 0.55 });
    const mesh = new THREE.Mesh(geometry, material);
    scene.add(mesh);
    const resize = () => { renderer.setSize(canvas.current.clientWidth, canvas.current.clientHeight, false); };
    resize();
    const observer = new ResizeObserver(resize);
    observer.observe(canvas.current);
    let frame;
    const render = () => { mesh.rotation.x += 0.003; mesh.rotation.y += 0.006; renderer.render(scene, camera); frame = requestAnimationFrame(render); };
    render();
    return () => { cancelAnimationFrame(frame); observer.disconnect(); geometry.dispose(); material.dispose(); renderer.dispose(); };
  }, []);
  return <canvas ref={canvas} className="three-accent" aria-label="Visualización ecológica" />;
}

export default function App() {
  useEffect(() => {
    animate('.hero-title', { opacity: [0, 1], translateY: [-18, 0], duration: 800, ease: 'out(4)' });
    animate('.species-card', { opacity: [0, 1], translateY: [18, 0], delay: stagger(100), duration: 650, ease: 'out(3)' });
  }, []);
  const selectSpecies = (name) => {
    const message = JSON.stringify({ type: 'species_selected', name });
    if (window.EcoRastro?.postMessage) window.EcoRastro.postMessage(message);
    else window.parent.postMessage(JSON.parse(message), '*');
  };
  return <main className="visual-shell">
    <section className="hero">
      <div><span className="eyebrow">ECO RASTRO · VISUAL</span><h1 className="hero-title">Explora la biodiversidad</h1><p>Una vista interactiva de las especies registradas.</p></div>
      <ThreeAccent />
    </section>
    <section className="species-grid">{species.map((item) => <article className="species-card" key={item.name} style={{ '--accent': item.color }}><span>{item.type}</span><h2>{item.name}</h2><p>{item.family}</p><button onClick={() => selectSpecies(item.name)}>Ver especie</button></article>)}</section>
  </main>;
}
