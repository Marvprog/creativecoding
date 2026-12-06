ArrayList<Particle> particleSystem = new ArrayList<Particle>();

PVector wind = new PVector(0, 0);

void setup() {
  size(600, 600, P2D);
  colorMode(HSB, 255);
  blendMode(ADD);
}

void draw() {
  background(0);

  if (particleSystem.size() < 150) {
    particleSystem.add(new Particle());
  }

  wind.x = sin(frameCount * 0.03) * 0.25;


  for (Particle particle : particleSystem) {

    if (particle.isDead()) {
      particle.reset();
    }

    particle.acceleration = wind.copy();

    particle.update();
    particle.show();
  }
}
