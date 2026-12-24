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
# package org.allbinary.game.configuration.persistance

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration; module Persistance

class GameDifficultyFactory
    attr_accessor :level

    def jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory
        @level = 0
    end

    def initialize
        jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory_instance
    end
    

    def setLevel(level)
        @level = level
    end
    

    def getLevel()
        return @level
    end

    def self.instance()
        GameDifficultyFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory_instance) ? @@jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory_instance : nil
    end

    def self.instance=(value)
        GameDifficultyFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_persistance_GameDifficultyFactory_instance = GameDifficultyFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameDifficultyFactory.java_static_fields
            return GameDifficultyFactory.const_get(name, false) if GameDifficultyFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GameDifficultyFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

