// Where the shapes that move by the laws of a problem are, as transforms at equal steps of time.

/**
 * Where the ball of rizo.html is at equal steps of time. It rolls without
 * slipping, so 2/7 of its energy goes to the turn, and it leaves the rail where
 * sin θ = 10/17. The lengths are the ones of the drawing and gravity is 1.
 */
export function rollLoop() {
  const step = 0.1;
  const start = { x: 31, y: 120 };
  const bend = { x: 250, y: 240, radius: 70 };
  const loop = { x: 345, y: 215, radius: 95 };
  const leaving = Math.asin(10 / 17);

  const ramp = 169.5 * Math.SQRT2;
  const flat = ramp + (bend.radius * Math.PI) / 4;
  const rise = flat + loop.x - bend.x;
  const end = rise + loop.radius * (Math.PI / 2 + leaving);

  const onRail = (way: number) => {
    if (way < ramp) {
      const side = way * Math.SQRT1_2;
      return { x: start.x + side, y: start.y + side };
    }
    if (way < flat) {
      return onCircle(bend, (3 * Math.PI) / 4 - (way - ramp) / bend.radius);
    }
    if (way < rise) return { x: bend.x + way - flat, y: loop.y + loop.radius };
    return onCircle(loop, Math.PI / 2 - (way - rise) / loop.radius);
  };

  const places = [];
  for (let way = 0.5; way < end;) {
    const place = onRail(way);
    places.push(place);
    way += Math.sqrt((10 / 7) * (place.y - start.y)) * step;
  }

  const from = onRail(end);
  const speed = Math.sqrt(loop.radius * Math.sin(leaving));
  // How long the ball flies until it meets the loop again.
  const flight = 24.1;
  for (let time = 0; time < flight; time += step) {
    places.push({
      x: from.x - speed * Math.sin(leaving) * time,
      y: from.y - speed * Math.cos(leaving) * time + time ** 2 / 2,
    });
  }
  return places.map(({ x, y }) => `translate(${x}px, ${y}px)`);
}

function onCircle(
  circle: { x: number; y: number; radius: number },
  angle: number,
) {
  return {
    x: circle.x + circle.radius * Math.cos(angle),
    y: circle.y + circle.radius * Math.sin(angle),
  };
}

/**
 * Where the wave of tsunami.html is at equal steps of time. Its speed and its
 * width follow the square root of the depth, and its height the inverse of the
 * fourth root.
 */
export function crossSea() {
  const slope = { from: 180, to: 430 };
  const transforms = [];
  for (let x = 65; x < 414;) {
    const depth = Math.min(1, (slope.to - x) / (slope.to - slope.from));
    transforms.push(
      `translate(${x}px, 150px) scale(${20 * Math.sqrt(depth)}, ${24 * depth ** -0.25})`,
    );
    x += 3 * Math.sqrt(depth);
  }
  return transforms;
}
