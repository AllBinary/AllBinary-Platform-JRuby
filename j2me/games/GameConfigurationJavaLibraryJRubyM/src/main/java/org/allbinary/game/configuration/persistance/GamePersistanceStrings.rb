# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

class GamePersistanceStrings
    attr_accessor :SAVED_GAME_RECORD_ID, :SAVED_GAME_CONFIGURATION_RECORD_ID, :DEFAULT_INPUT_MAPPING_RECORD_ID, :SAVED_INPUT_CONFIGURATION_RECORD_ID

    def jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings
        @SAVED_GAME_RECORD_ID = "_SG"
        @SAVED_GAME_CONFIGURATION_RECORD_ID = "_SGC"
        @DEFAULT_INPUT_MAPPING_RECORD_ID = "_DIM"
        @SAVED_INPUT_CONFIGURATION_RECORD_ID = "_SIC"
    end

    def initialize
        jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings_instance
    end

    def self.instance()
        GamePersistanceStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings_instance) ? @@jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings_instance : nil
    end

    def self.instance=(value)
        GamePersistanceStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_persistance_GamePersistanceStrings_instance = GamePersistanceStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GamePersistanceStrings.java_static_fields
            return GamePersistanceStrings.const_get(name, false) if GamePersistanceStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GamePersistanceStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

