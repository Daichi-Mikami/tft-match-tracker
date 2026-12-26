
void main() {
  String composition = 'アッシュ・ルル';
  int placement = 5;
  int currentLp = 100;
  int lpChange = 40;
  int nextLp = currentLp + lpChange;

  print('$composition で $placement 位でしたわ');
  print('LPは $currentLp から $nextLp になりましたわ');
  if (placement <= 4) {
  print('Top4ですわ');
} else {
  print('次こそですわ');
}
List<int> placements = [6, 1, 4, 5, 2, 3, 8];
int total = 0;

for (int p in placements) {
  total += p;
}

double average = total / placements.length;
print('${placements.length}試合の平均順位は $average 位ですわ');
int top4Count = 0;

for (int p in placements) {
  if (p <= 4) {
    top4Count++;
  }
}

double top4Rate = top4Count / placements.length * 100;
print('Top4は $top4Count 回、Top4率は ${top4Rate.toStringAsFixed(
1)}% ですわ');
print('平均順位は ${averagePlacement(placements).toStringAsFixed(1)} 位ですわ');

List<int> otherPlacements = [2, 3, 1, 4, 8];
print('別のリストの平均順位は ${averagePlacement(otherPlacements).
toStringAsFixed(1)} 位ですわ');
var match1 = MatchResult('アッシュ・ルル', 6, -25);
var match2 = MatchResult('ジャックス', 1, 40);
var match3 = MatchResult('反逆者', 2, 35);

print('${match1.composition} で ${match1.placement} 位、LP増減は ${match1.lpChange} ですわ');
print('${match2.composition} で ${match2.placement} 位、LP増減は ${match2.lpChange} ですわ');
print('${match3.composition} で ${match3.placement} 位、LP増減は ${match3.lpChange} ですわ');

List<MatchResult> matches = [match1, match2, match3, MatchResult('ファスト８', 3, 35)];

for (var match in matches) {
  print('${match.composition} で ${match.placement} 位、LP増減は ${match.lpChange} ですわ');
}
}

double averagePlacement(List<int> placements) {
  int total = 0;

  for (int p in placements) {
    total += p;
  }

  return total / placements.length;
}

class MatchResult {
  String composition;
  int placement;
  int lpChange;

  MatchResult(this.composition, this.placement, this.lpChange);
}