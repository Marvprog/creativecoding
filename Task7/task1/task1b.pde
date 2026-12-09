
class Agent {

  PVector location;
  PVector velocity;
  PVector acceleration;

  Agent() {
    location = new PVector(random(width), random(height));
    velocity = PVector.random2D();
    velocity.mult(3);
    acceleration = new PVector(0, 0);
  }

  void flock(ArrayList<Agent> agents) {

    for (Agent other : agents) {

      float d = PVector.dist(location, other.location);

      if (d > 0 && d < 60) {

        // Alignment: gleiche Flugrichtung
        acceleration.add(PVector.mult(other.velocity, 0.02));

        // Cohesion: zusammenbleiben
        PVector dir = PVector.sub(other.location, location);
        acceleration.add(PVector.mult(dir, 0.001));

        // Separation: Abstand halten
        if (d < 20) {
          dir.normalize();
          dir.mult(-0.2);
          acceleration.add(dir);
        }
      }
    }
  }

  void flee() {
    PVector mouse = new PVector(mouseX, mouseY);

    if (PVector.dist(location, mouse) < 100) {
      PVector dir = PVector.sub(location, mouse);
      dir.normalize();
      dir.mult(0.5);
      acceleration.add(dir);
    }
  }

  void update() {
    velocity.add(acceleration);
    velocity.setMag(3);
    location.add(velocity);
    acceleration.mult(0);
    checkEdges();
  }

  void checkEdges() {
    if (location.x > width) location.x = 0;
    if (location.x < 0) location.x = width;
    if (location.y > height) location.y = 0;
    if (location.y < 0) location.y = height;
  }

  void show() {
    float angle = atan2(velocity.y, velocity.x);
    float hue = (millis() * 0.02) % 255;

    pushMatrix();
    translate(location.x, location.y);
    rotate(angle);
    fill(hue, 255, 255);
    triangle(12, 0, -7, -5, -7, 5);
    popMatrix();
  }
}
