class Mover {
  PVector location;
  PVector velocity;
  PVector acceleration = new PVector(0, 0);

  Mover() {
    float rndVelScale = 5;
    location = new PVector(random(width), random(height));
    velocity = new PVector(random(-rndVelScale, rndVelScale), random(-rndVelScale, rndVelScale));
  }

  void checkEdges() {
    if ((location.x > width) || (location.x < 0)) {
      velocity.x = -velocity.x;
    }
    if ((location.y > height) || (location.y < 0)) {
      velocity.y = -velocity.y;
    }
  }

  void show() {
    float r = 15;
    ellipse(location.x, location.y, 2 * r, 2 * r);
  }

  void update() {
    velocity.add(acceleration);
    velocity.limit(10);
    location.add(velocity);
    checkEdges();
  }
}
