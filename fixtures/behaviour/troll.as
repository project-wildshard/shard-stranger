// AC5: the troll heals 3 a call until a hit's tags say fire (bit 0 of the hit's mask, the row's `fire` tag alias).
import { Actor, Do, Event, State } from './generated/troll';
export function onHit(attacker:i32, amount:f64, part:f64):void { State.burnt=(i32(Event.d)&1)!=0; }
export function onTick(dt:f64):void { if(!State.burnt) Do.heal(Actor.self,3); }
