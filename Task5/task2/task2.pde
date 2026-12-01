ArrayList<Mover> movers = new ArrayList<Mover>();

void setup() {
  size(900, 512);
  strokeWeight(2);

  for (int i = 0; i < 100; ++i) {
    movers.add(new Mover());
  }
}

void draw() {
  background(255);

  PVector mouse = new PVector(mouseX, mouseY);

  fill(127, 100);
  for (Mover mover : movers) {
    PVector dir = PVector.sub(mouse, mover.location);
    dir.normalize();
    dir.mult(0.5);
    mover.acceleration = mousePressed ? dir.mult(-1) : dir;
    mover.update();
    // draw
    pushMatrix();
    translate(mover.location.x, mover.location.y);
    rotate(mover.angle);
    triangle(0, -7, 20, 0, 0, 7);
    popMatrix();
  }

  fill(mousePressed ? #ED4D02 : #7BED02);
  circle(mouseX, mouseY, 20);
}
