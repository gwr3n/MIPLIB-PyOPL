/* Maximum-value 3D packing with item-specific allowed orientations. */
int nItems = ...;
int nOrientations = ...;
int nItemPairs = ...;
float containerLength = ...;
float containerWidth = ...;
float containerHeight = ...;
range Items = 0..nItems-1;
range Orientations = 1..nOrientations;
range ItemPairs = 1..nItemPairs;
int orientationItem[Orientations] = ...;
float orientationLength[Orientations] = ...;
float orientationWidth[Orientations] = ...;
float orientationHeight[Orientations] = ...;
float itemProfit[Items] = ...;
int pairFirst[ItemPairs] = ...;
int pairSecond[ItemPairs] = ...;

dvar boolean loadItem[Items];
dvar boolean chooseOrientation[Orientations];
dvar float+ itemLength[Items];
dvar float+ itemWidth[Items];
dvar float+ itemHeight[Items];
dvar float+ positionX[Items];
dvar float+ positionY[Items];
dvar float+ positionZ[Items];
dvar boolean firstBeforeSecondX[ItemPairs];
dvar boolean secondBeforeFirstX[ItemPairs];
dvar boolean firstBeforeSecondY[ItemPairs];
dvar boolean secondBeforeFirstY[ItemPairs];
dvar boolean firstBeforeSecondZ[ItemPairs];
dvar boolean secondBeforeFirstZ[ItemPairs];

maximize TotalLoadedValue:
  sum(i in Items) itemProfit[i] * loadItem[i];

subject to {
  // A loaded item chooses exactly one allowed orientation; unloaded items have zero extent.
  forall(i in Items) {
    OneOrientationIfLoaded:
      sum(o in Orientations: orientationItem[o] == i) chooseOrientation[o] == loadItem[i];
    ItemLengthFromOrientation:
      itemLength[i] == sum(o in Orientations: orientationItem[o] == i)
        orientationLength[o] * chooseOrientation[o];
    ItemWidthFromOrientation:
      itemWidth[i] == sum(o in Orientations: orientationItem[o] == i)
        orientationWidth[o] * chooseOrientation[o];
    ItemHeightFromOrientation:
      itemHeight[i] == sum(o in Orientations: orientationItem[o] == i)
        orientationHeight[o] * chooseOrientation[o];
    FitsLength: positionX[i] + itemLength[i] <= containerLength;
    FitsWidth: positionY[i] + itemWidth[i] <= containerWidth;
    FitsHeight: positionZ[i] + itemHeight[i] <= containerHeight;
    PositionXBound: positionX[i] <= containerLength;
    PositionYBound: positionY[i] <= containerWidth;
    PositionZBound: positionZ[i] <= containerHeight;
  }

  // Every pair of loaded boxes must be separated along at least one axis.
  forall(p in ItemPairs) {
    XFirstBeforeSecond:
      positionX[pairFirst[p]] + itemLength[pairFirst[p]]
      <= positionX[pairSecond[p]] + containerLength * (1 - firstBeforeSecondX[p]);
    XSecondBeforeFirst:
      positionX[pairSecond[p]] + itemLength[pairSecond[p]]
      <= positionX[pairFirst[p]] + containerLength * (1 - secondBeforeFirstX[p]);
    YFirstBeforeSecond:
      positionY[pairFirst[p]] + itemWidth[pairFirst[p]]
      <= positionY[pairSecond[p]] + containerWidth * (1 - firstBeforeSecondY[p]);
    YSecondBeforeFirst:
      positionY[pairSecond[p]] + itemWidth[pairSecond[p]]
      <= positionY[pairFirst[p]] + containerWidth * (1 - secondBeforeFirstY[p]);
    ZFirstBeforeSecond:
      positionZ[pairFirst[p]] + itemHeight[pairFirst[p]]
      <= positionZ[pairSecond[p]] + containerHeight * (1 - firstBeforeSecondZ[p]);
    ZSecondBeforeFirst:
      positionZ[pairSecond[p]] + itemHeight[pairSecond[p]]
      <= positionZ[pairFirst[p]] + containerHeight * (1 - secondBeforeFirstZ[p]);
    PairSeparationChoice:
      firstBeforeSecondX[p] + secondBeforeFirstX[p]
      + firstBeforeSecondY[p] + secondBeforeFirstY[p]
      + firstBeforeSecondZ[p] + secondBeforeFirstZ[p]
      >= loadItem[pairFirst[p]] + loadItem[pairSecond[p]] - 1;
  }
}
