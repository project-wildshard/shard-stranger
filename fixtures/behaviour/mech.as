// AC6: an armoured mech fires laser and rockets from range; once a plate breaks (part.broken) it jets in on the player
// (a leap) and stomps. jets: 0 grounded, 1 aloft, 2 down.
import { Actor, Do, Event, Move, Read, State, Strike } from './generated/mech1';
export function onPartBroken(part:i32):void { if(i32(Event.subject)==Actor.mech) State.broken=State.broken+1; }
export function onMoveDone(move:i32, done:bool):void {
  if(State.jets!=1) return;
  State.jets=2;
  const p=Read.nearestPlayer(Actor.mech);
  if(p!=0) Do.move(Actor.mech,Move.walk,p);
}
export function onTick(dt:f64):void {
  const p=Read.nearestPlayer(Actor.mech);
  State.calls=State.calls+1;
  const n=State.calls;
  if(p==0) return;
  if(State.broken==0) { if(n%10==0) Do.strike(Actor.mech,n%20==0?Strike.laser:Strike.rockets,p); }
  else if(State.jets==0) { State.jets=1; Do.move(Actor.mech,Move.jets,p); }
  else if(State.jets==2 && n%10==0) Do.strike(Actor.mech,Strike.stomp,p);
}
