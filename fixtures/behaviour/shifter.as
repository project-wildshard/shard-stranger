// AC6: the man (a biped) and the beast (a quadruped). Path a: at 75% the man's `beast` channel swaps its look on one
// body; path b: at 50% it despawns and the beast stands in its place at its hp %. form: 0 man, 1 swapped, 2 beast.
import { Actor, Do, Read, State } from './generated/shifter';
export function onStart():void { Do.despawn(Actor.beast); }
export function onTick(dt:f64):void {
  const hp=Read.hpShare(Actor.man);
  if(State.form==0 && hp<=0.75) { Do.actorChannel(Actor.man,0,1); State.form=1; }
  else if(State.form==1 && hp<=0.5) { Do.despawn(Actor.man,Actor.beast); State.form=2; }
}
