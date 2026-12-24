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
# package org.allbinary.game.configuration

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration

class GameSpeed
    

    def getSpeed()
        speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED
        return (((((speedGameConfiguration.getMaxValue().to_i - speedGameConfiguration.getValue().to_i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def getDelay()
        speedGameConfiguration = GameConfigurationCentral.getInstance().SPEED
        return ((((19 * (speedGameConfiguration.getMaxValue().to_i - speedGameConfiguration.getValue().to_i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_GameSpeed_instance
    end

    def self.instance()
        GameSpeed.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_GameSpeed_instance) ? @@jfields_org_allbinary_game_configuration_GameSpeed_instance : nil
    end

    def self.instance=(value)
        GameSpeed.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_GameSpeed_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_GameSpeed_instance = GameSpeed.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameSpeed.java_static_fields
            return GameSpeed.const_get(name, false) if GameSpeed.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :GameConfiguration, "org/allbinary/game/configuration/GameConfiguration" unless const_defined?(:GameConfiguration, false)
autoload :GameConfigurationCentral, "org/allbinary/game/configuration/GameConfigurationCentral" unless const_defined?(:GameConfigurationCentral, false)

begin
    GameSpeed.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

