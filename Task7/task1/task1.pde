ArrayList<Agent> agents = new ArrayList<Agent>();

void setup() {
  size(900, 600);
  colorMode(HSB, 255);
  noStroke();

  for (int i = 0; i < 80; i++) {
    agents.add(new Agent());
  }
}

void draw() {
  background(0);

  for (Agent agent : agents) {
    agent.flock(agents);
    agent.flee();
    agent.update();
    agent.show();
  }
}
