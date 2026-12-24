#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.combat.damage

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/combat/damage/DamageableInterface"

module ::Org; module Allbinary; module Game; module Combat; module Damage

class DamageableBaseBehavior
    include DamageableInterface
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_combat_damage_DamageableBaseBehavior_instance
    end
    

    def getName()
        return self.class.java_name
    end
    java_overload :getName, 0
    

    # throws Exception
    def damage(damage, damageType)
    end
    java_overload :damage, 2
    

    # throws Exception
    def getDamage(damageType)
        return 6000
    end
    java_overload :getDamage, 1

    def self.instance()
        DamageableBaseBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_combat_damage_DamageableBaseBehavior_instance) ? @@jfields_org_allbinary_game_combat_damage_DamageableBaseBehavior_instance : nil
    end

    def self.instance=(value)
        DamageableBaseBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_combat_damage_DamageableBaseBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_combat_damage_DamageableBaseBehavior_instance = DamageableBaseBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DamageableBaseBehavior.java_static_fields
            return DamageableBaseBehavior.const_get(name, false) if DamageableBaseBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    DamageableBaseBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

