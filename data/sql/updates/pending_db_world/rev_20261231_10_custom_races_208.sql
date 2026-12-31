-- CoA Custom Races 2.0.8: Deathknell Beginner Book, Forgotten/Twins Common language, Resilient Constitution for vanilla classes, Dreamtalon (64).

-- Fixes of 2026-12, safe to run again.
-- Beginner's Book of Ascension in Deathknell (reported at map position 49.9, 58.3 of the Deathknell start map,
-- world 1846.9 / 1604.2, ground height from the neighbouring spawns). Creature 75118 comes from rev_20260918_20.
DELETE FROM `creature` WHERE `guid` = 9000011;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`, `ScriptName`, `VerifiedBuild`, `CreateObject`, `Comment`)
SELECT 9000011, 75118, 0, 0, 0, 1, 1, 0, 1846.9, 1604.2, 95.0, 3.14, 300, 0, 0, 1, 0, 0, 0, 0, 0, '', NULL, 0, 'Beginner''s Book of Ascension: Deathknell'
WHERE EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 75118);

-- Forgotten (32) and The Twins (96) could not chat: both use race mask bit 31, which no language row had. Both are Alliance: Common.
-- Players learn it at their next login.
UPDATE IGNORE `playercreateinfo_skills` SET `raceMask` = `raceMask` | 0x80000000
WHERE `skill` = 98 AND `classMask` = 0 AND `raceMask` <> 0 AND (`raceMask` & 0x80000000) = 0 AND (`raceMask` & 1) = 1;

-- Resilient Constitution (552011) for the vanilla classes (1-9 and 11), as the CoA classes have it. Existing characters learn it at login.
DELETE FROM `playercreateinfo_spell_custom` WHERE `racemask` = 0 AND `classmask` = 1535 AND `Spell` = 552011;
INSERT INTO `playercreateinfo_spell_custom` (`racemask`, `classmask`, `Spell`, `Note`) VALUES (0, 1535, 552011, 'vanilla classes: Resilient Constitution');

-- Dreamtalon, race 64 (scratch_bugs/dream/race.py). Re-runnable.
START TRANSACTION;
DELETE FROM `playercreateinfo` WHERE `race` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `playercreateinfo` WHERE `race` = 94;
UPDATE dt_c SET `race` = 64;
INSERT INTO `playercreateinfo` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
DELETE FROM `playercreateinfo_item` WHERE `race` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `playercreateinfo_item` WHERE `race` = 94;
UPDATE dt_c SET `race` = 64;
INSERT INTO `playercreateinfo_item` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
DELETE FROM `playercreateinfo_action` WHERE `race` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `playercreateinfo_action` WHERE `race` = 94;
UPDATE dt_c SET `race` = 64;
INSERT INTO `playercreateinfo_action` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
DELETE FROM `ascension_custom_class_race` WHERE `race` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `ascension_custom_class_race` WHERE `race` = 94;
UPDATE dt_c SET `race` = 64;
INSERT INTO `ascension_custom_class_race` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
DELETE FROM `player_race_stats` WHERE `Race` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `player_race_stats` WHERE `Race` = 4;
UPDATE dt_c SET `Race` = 64;
INSERT INTO `player_race_stats` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
DELETE FROM `player_totem_model` WHERE `RaceID` = 64;
CREATE TEMPORARY TABLE dt_c SELECT * FROM `player_totem_model` WHERE `RaceID` = 126;
UPDATE dt_c SET `RaceID` = 64;
INSERT INTO `player_totem_model` SELECT * FROM dt_c;
DROP TEMPORARY TABLE dt_c;
UPDATE playercreateinfo a JOIN (SELECT * FROM playercreateinfo WHERE race = 4 ORDER BY class LIMIT 1) b SET a.map=b.map, a.zone=b.zone, a.position_x=b.position_x, a.position_y=b.position_y, a.position_z=b.position_z, a.orientation=b.orientation WHERE a.race = 64;
DELETE FROM creature_model_info WHERE DisplayID = 999464;
INSERT INTO creature_model_info SELECT 999464,BoundingRadius,CombatReach,Gender,DisplayID_Other_Gender,VerifiedBuild FROM creature_model_info WHERE DisplayID = 999401;
DELETE FROM spell_dbc WHERE ID=15000641;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15000943;
UPDATE dt_s SET ID=15000641, SpellIconID=5821, Name_Lang_enUS='Dreamwoven Reflexes', NameSubtext_Lang_enUS='Racial Passive', Description_Lang_enUS='Half of you is always a dream away. Chance to dodge increased by 2%.', AuraDescription_Lang_enUS='Half of you is always a dream away. Chance to dodge increased by 2%.', Effect_1=6, EffectAura_1=49, EffectBasePoints_1=1, EffectMiscValue_1=0;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000642;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15000943;
UPDATE dt_s SET ID=15000642, SpellIconID=4980, Name_Lang_enUS='Pack Runner', NameSubtext_Lang_enUS='Racial Passive', Description_Lang_enUS='The pack never stops moving. Movement speed increased by 2%.', AuraDescription_Lang_enUS='The pack never stops moving. Movement speed increased by 2%.', Effect_1=6, EffectAura_1=129, EffectBasePoints_1=1, EffectMiscValue_1=0;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000643;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15000943;
UPDATE dt_s SET ID=15000643, SpellIconID=736, Name_Lang_enUS='Clean Claws', NameSubtext_Lang_enUS='Racial Passive', Description_Lang_enUS='No knife is sharper than your claws. Skinning skill increased by 5.', AuraDescription_Lang_enUS='No knife is sharper than your claws. Skinning skill increased by 5.', Effect_1=6, EffectAura_1=30, EffectBasePoints_1=4, EffectMiscValue_1=393;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000644;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15000943;
UPDATE dt_s SET ID=15000644, SpellIconID=4992, Name_Lang_enUS='Sabre Fangs', NameSubtext_Lang_enUS='Racial Passive', Description_Lang_enUS='You know where to bite. Chance to critically hit with attacks and spells increased by 1%.', AuraDescription_Lang_enUS='You know where to bite. Chance to critically hit with attacks and spells increased by 1%.', Effect_1=6, EffectAura_1=290, EffectBasePoints_1=0, EffectMiscValue_1=0;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000645;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15001084;
UPDATE dt_s SET ID=15000645, SpellIconID=5180, Name_Lang_enUS='Call of the Pack', NameSubtext_Lang_enUS='Racial', Description_Lang_enUS='Call two Baby Sabretooth Raptors to fight at your side for 30 sec. While they live, your attack speed is increased by 10% and your spell haste by 10%. 2 minute cooldown.', AuraDescription_Lang_enUS='Call two Baby Sabretooth Raptors to fight at your side for 30 sec. While they live, your attack speed is increased by 10% and your spell haste by 10%. 2 minute cooldown.', Effect_1=3, ImplicitTargetA_1=1, DurationIndex=0, SpellVisualID_1=0, RecoveryTime=120000, Effect_2=0, Effect_3=0;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000646;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=15000943;
UPDATE dt_s SET ID=15000646, SpellIconID=5180, Name_Lang_enUS='Pack Frenzy', NameSubtext_Lang_enUS='', Description_Lang_enUS='Attack speed and spell haste increased by 10% while your hatchlings fight.', AuraDescription_Lang_enUS='Attack speed and spell haste increased by 10% while your hatchlings fight.', Effect_1=6, EffectAura_1=192, EffectBasePoints_1=9, EffectMiscValue_1=0, Effect_2=6, EffectAura_2=65, EffectBasePoints_2=9, EffectDieSides_2=1, ImplicitTargetA_2=1, Effect_3=6, EffectAura_3=226, EffectAuraPeriod_3=1000, EffectBasePoints_3=0, EffectDieSides_3=1, ImplicitTargetA_3=1, DurationIndex=9, Attributes=Attributes&~208;
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_dbc WHERE ID=15000647;
CREATE TEMPORARY TABLE dt_s SELECT * FROM spell_dbc WHERE ID=14001006;
UPDATE dt_s SET ID=15000647, SpellIconID=1180, Name_Lang_enUS='Dreamchase', NameSubtext_Lang_enUS='Racial', Description_Lang_enUS='Drop low and run as fast as a ground mount, increasing your run speed by 100%. Takes as long to start as a mount, cannot be used in combat and ends when you enter combat or cast it again.', AuraDescription_Lang_enUS='Drop low and run as fast as a ground mount, increasing your run speed by 100%. Takes as long to start as a mount, cannot be used in combat and ends when you enter combat or cast it again.';
INSERT INTO spell_dbc SELECT * FROM dt_s;
DROP TEMPORARY TABLE dt_s;
DELETE FROM spell_script_names WHERE spell_id IN (15000645,15000646,15000647);
INSERT INTO spell_script_names (spell_id,ScriptName) VALUES (15000645,'spell_dreamtalon_call'),(15000646,'spell_dreamtalon_frenzy'),(15000647,'spell_centaur_gallop'),(15000647,'spell_centaur_gallop_aura');
DELETE FROM creature_template WHERE entry=15000950;
CREATE TEMPORARY TABLE dt_t SELECT * FROM creature_template WHERE entry=1964;
UPDATE dt_t SET entry=15000950, name='Azure Hatchling', subname='', ScriptName='', AIName='', gossip_menu_id=0, npcflag=0, minlevel=1, maxlevel=80, lootid=0, type=1, family=11, type_flags=0, HealthModifier=1, skinloot=0, pickpocketloot=0;
INSERT INTO creature_template SELECT * FROM dt_t;
DROP TEMPORARY TABLE dt_t;
DELETE FROM creature_template_model WHERE CreatureID=15000950;
INSERT INTO creature_template_model (CreatureID,Idx,CreatureDisplayID,DisplayScale,Probability,VerifiedBuild) VALUES (15000950,0,82,0.26,1,0);
DELETE FROM creature_template WHERE entry=15000951;
CREATE TEMPORARY TABLE dt_t SELECT * FROM creature_template WHERE entry=1964;
UPDATE dt_t SET entry=15000951, name='Verdant Hatchling', subname='', ScriptName='', AIName='', gossip_menu_id=0, npcflag=0, minlevel=1, maxlevel=80, lootid=0, type=1, family=11, type_flags=0, HealthModifier=1, skinloot=0, pickpocketloot=0;
INSERT INTO creature_template SELECT * FROM dt_t;
DROP TEMPORARY TABLE dt_t;
DELETE FROM creature_template_model WHERE CreatureID=15000951;
INSERT INTO creature_template_model (CreatureID,Idx,CreatureDisplayID,DisplayScale,Probability,VerifiedBuild) VALUES (15000951,0,83,0.26,1,0);
INSERT IGNORE INTO creature_model_info (DisplayID,BoundingRadius,CombatReach,Gender,DisplayID_Other_Gender) VALUES (83,0.611111,2.03128,2,0);
COMMIT;
