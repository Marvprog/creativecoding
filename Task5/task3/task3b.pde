class Particle {

  PVector location;
  PVector velocity;
  PVector acceleration;

  float lifespan;
  float hue;

  Particle() {
    reset();
  }

  void reset() {
    location = new PVector(width / 2 + random(-15, 15), height);
    velocity = new PVector(random(-1, 1), random(-6, -3));
    acceleration = new PVector(0, 0);

    lifespan = 255;

    // Farbton abhängig von der vergangenen Zeit
    hue = (millis() * 0.01) % 255;
  }

  void update() {
    velocity.add(acceleration);
    velocity.limit(10);
    location.add(velocity);

    lifespan -= 3;
  }

  void show() {
    // Leuchteffekt mit wechselnder Farbe
    for (int s = 80; s > 0; s -= 8) {
      fill(hue, 255, 255, lifespan / 255 * 12);
      circle(location.x, location.y, s);
    }
  }

  boolean isDead() {
    return lifespan <= 0;
  }
}
