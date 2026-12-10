// Temporary spawn points are attached to canonical place IDs, not model coordinates.
// Offsets are local walkable-space nudges in metres; tune only after route/collision validation.
export const CHARACTER_SPAWNS = {
  cassidy: { anchor: "PLA-001", offsetEastSouth: [9, 16], rotation: 3.14159, scale: 1 },
  femaleResidents: [
    { anchor: "PLA-002", offsetEastSouth: [13, 14], rotation: 1.1, scale: 1 },
    { anchor: "PLA-003", offsetEastSouth: [34, 18], rotation: 2.4, scale: 1 },
    { anchor: "PLA-051", offsetEastSouth: [-32, 58], rotation: 0.4, scale: 1 },
    { anchor: "PLA-046", offsetEastSouth: [-28, 24], rotation: 2, scale: 1 },
    { anchor: "PLA-039", offsetEastSouth: [20, 22], rotation: 1.57, scale: 1 }
  ],
  maleResidents: [
    { anchor: "PLA-001", offsetEastSouth: [-16, 20], rotation: 2, scale: 1 },
    { anchor: "PLA-052", offsetEastSouth: [-34, 54], rotation: 0.7, scale: 1 },
    { anchor: "PLA-053", offsetEastSouth: [42, 58], rotation: 1.6, scale: 1 },
    { anchor: "PLA-041", offsetEastSouth: [20, 34], rotation: 1.57, scale: 1 },
    { anchor: "PLA-040", offsetEastSouth: [-25, 42], rotation: 0, scale: 1 }
  ]
};
