// AC5, OF25: the dragon climbs, then orbits the player breathing fire and spitting fireballs; its encounter's hp gate
// (half) lands it, and it walks in to fight on with claws and tail. Landed but whole again (its respawn stood it up), it
// takes wing anew. phase: 0 air, 1 landed.
import { Actor, Do, Move, Read, State, Strike } from './generated/dragon';
export function onStart():void { Do.move(Actor.dragon,Move.climb); }
export function onMoveDone(move:i32, done:bool):void {
  if(State.phase==0) Do.move(Actor.dragon,Move.orbit); else Do.move(Actor.dragon,Move.walk,Read.nearestPlayer(Actor.dragon));
}
export function onTick(dt:f64):void {
  const p=Read.nearestPlayer(Actor.dragon), hp=Read.hpShare(Actor.dragon);
  if(State.phase==0 && hp<=0.5) { State.phase=1; Do.move(Actor.dragon,Move.land); }
  else if(State.phase==1 && hp>0.5) { State.phase=0; Do.move(Actor.dragon,Move.climb); }
  State.calls=State.calls+1;
  const n=State.calls;
  if(p!=0 && n%6==0) {
    if(State.phase==0) Do.strike(Actor.dragon,n%12==0?Strike.breath:Strike.fireball,p);
    else Do.strike(Actor.dragon,n%12==0?Strike.claw:Strike.tail,p);
  }
}
