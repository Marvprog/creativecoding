ArrayList<Particle> particleSystem = new ArrayList<Particle>();
PVector emitter = new PVector(0, 0);
PVector wind = new PVector(0, 0);
PImage imgParticle;

void setup() {
  size(600, 600, P2D);
  strokeWeight(4);
  fill(255);
  noStroke();
  imageMode(CENTER);
  colorMode(HSB, 255);
  blendMode(ADD);
  background(0);
  imgParticle = loadImage("blackSmoke24.png");
  emitter.set(width / 2, height);
}


void init(Particle particle) {
  particle.reset();
  particle.location.set(emitter);
  particle.hue = ((0.01 * millis()) % 256);
  particle.applyForce(new PVector(random(-2, 2), random(-15, -1)));
}

void draw() {
  background(0);
  if (100 > particleSystem.size()) {
    Particle particle = new Particle();
    particleSystem.add(particle);
    init(particle);
  }

  if (frameCount % 60 == 0) {
    wind = PVector.mult(PVector.random2D(), 0.3);
  }

  for (Particle particle : particleSystem) {
    if (particle.isDead()) {
      init(particle);
    }
    particle.applyForce(wind);
    particle.update(4);
    pushMatrix();
    tint(particle.hue, 255, 255, particle.lifespan);
    image(imgParticle, particle.location.x, particle.location.y, 256, 256);
    popMatrix();
  }
  stroke(255);
  PVector start = new PVector(width / 2, height / 2);
  PVector end = PVector.add(start, PVector.mult(wind, 100));
  line(start.x, start.y, end.x, end.y);
  PVector a = PVector.add(end, PVector.mult(wind, 50));
  PVector b = PVector.add(end, wind.copy().rotate(HALF_PI).mult(25));
  PVector c = PVector.add(end, wind.copy().rotate(-HALF_PI).mult(25));
  triangle(a.x, a.y, b.x, b.y, c.x, c.y);
  noStroke();

  //if(frameCount % 6 == 0) saveFrame("output-####.png");
}
