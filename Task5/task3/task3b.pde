class Particle {
  PVector location = new PVector(0, 0);
  PVector velocity = new PVector(0, 0);
  PVector acceleration = new PVector(0, 0);

  float mass = 1;
  float lifespan = 255;
  float hue = 0;

  void applyForce(PVector force_) {
    acceleration.add(PVector.div(force_, mass));
  }

  boolean isDead() {
    return lifespan < 0;
  }

  void reset() {
    location.mult(0);
    velocity.mult(0);
    acceleration.mult(0);
    mass = 1;
    lifespan = 255;
    hue = 0;
  }

  void update(float lifeLoss) {
    velocity.add(acceleration);
    velocity.limit(10);
    location.add(velocity);
    acceleration.mult(0);

    lifespan -= lifeLoss;
  }
}
