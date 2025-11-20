self:
{
  pkgs,
  afmt,
  name ? "cmt",
  widths ? [
    72
    80
    100
    120
  ],
  ...
}@options:
let
  cmtWithWidth =
    width:
    let
      width' = toString width;
      goal = toString (width - 2);
    in
    pkgs.writeShellApplication {
      name = "${name}${width'}";
      text = ''exec ${afmt} -w${width'} -g${goal} "''$@"'';
    };
in
map cmtWithWidth widths
