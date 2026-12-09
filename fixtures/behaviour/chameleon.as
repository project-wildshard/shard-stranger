// AC5: the chameleon is faded (channel 0.1) and unlockable until the nearest player is inside its 4 m reveal radius;
// then it shows, is lockable, and its tongue pulls that player 6 m, once.
import { Actor, Do, Read, State } from './generated/chameleon';
export function onTick(dt:f64):void {
  const p=Read.nearestPlayer(Actor.self), d=p==0?1e9:Read.distance(Actor.self,p);
  if(d<=4) {
    Do.actorChannel(Actor.self,0,1); Do.lockable(Actor.self,true);
    if(!State.tongue) { Do.pull(p,6,Actor.self); State.tongue=true; }
  } else { Do.actorChannel(Actor.self,0,0.1); Do.lockable(Actor.self,false); }
}
