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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Combat; module Damage

class ExplosionResources
    attr_accessor :EXPLOSION_90_RESOURCE, :EXPLOSION_60_RESOURCE, :HALF_EXPLOSION_RESOURCE, :THIRD_EXPLOSION_RESOURCE

    def jfields_org_allbinary_game_combat_damage_ExplosionResources
        @EXPLOSION_90_RESOURCE = "/explosion_sprite_90_by_90.png"
        @EXPLOSION_60_RESOURCE = "/explosion_sprite_60_by_60.png"
        @HALF_EXPLOSION_RESOURCE = "/explosion_sprite_30_by_30.png"
        @THIRD_EXPLOSION_RESOURCE = "/explosion_sprite_15_by_15.png"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_combat_damage_ExplosionResources_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_combat_damage_ExplosionResources
    end

    def self.instance()
        ExplosionResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_combat_damage_ExplosionResources_instance) ? @@jfields_org_allbinary_game_combat_damage_ExplosionResources_instance : nil
    end

    def self.instance=(value)
        ExplosionResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_combat_damage_ExplosionResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_combat_damage_ExplosionResources_instance = ExplosionResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ExplosionResources.java_static_fields
            return ExplosionResources.const_get(name, false) if ExplosionResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ExplosionResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

