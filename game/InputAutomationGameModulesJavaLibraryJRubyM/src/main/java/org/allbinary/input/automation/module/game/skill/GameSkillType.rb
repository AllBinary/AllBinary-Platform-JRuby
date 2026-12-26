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
# package org.allbinary.input.automation.module.game.skill

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Game; module Skill

class GameSkillType
    attr_accessor :SPELL_GAME_SKILL_TYPE, :name

    def jfields_org_allbinary_input_automation_module_game_skill_GameSkillType
        @SPELL_GAME_SKILL_TYPE = "SpellGameSkillType: "
        @name = nil unless instance_variable_defined?(:@name)
    end
    

    def initialize(name)
        jfields_org_allbinary_input_automation_module_game_skill_GameSkillType
        self.setName(name)
    end
    

    def getName()
        return @name
    end
    

    def setName(name)
        @name = name
    end
    

    def toString()
        return (@SPELL_GAME_SKILL_TYPE).java_text + (self.getName()).java_text
    end
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:MANA, GameSkillType.new("Mana"))
            const_set(:REPLENISH, GameSkillType.new("Replenish"))
            const_set(:TIMED, GameSkillType.new("Timed"))
            const_set(:ATTACK, GameSkillType.new("Attack"))
            const_set(:TRANSPORT, GameSkillType.new("Transport"))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:MANA, :REPLENISH, :TIMED, :ATTACK, :TRANSPORT].include?(name)
            GameSkillType.java_static_fields
            return GameSkillType.const_get(name, false) if GameSkillType.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GameSkillType.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

