{ lib', ... }:
lib'.merge' [
  ./helix
  ./kakoune
  ./flow-control

  (
    { self, ... }:
    {
      homeManagerModules.editors = {
        imports = with self.homeManagerModules; [
          helix
          kakoune
          flow-control
        ];
      };
    }
  )
]
