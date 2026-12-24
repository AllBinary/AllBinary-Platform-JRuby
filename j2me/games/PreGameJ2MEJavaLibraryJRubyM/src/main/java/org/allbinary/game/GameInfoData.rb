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
# package org.allbinary.game

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game

class GameInfoData
    attr_accessor :GAME_TYPE, :GAME_MODE, :PLAYER_TYPE, :HIGHEST_LEVEL, :CURRENT_LEVEL, :SOFTWARE_INFORMATION

    def jfields_org_allbinary_game_GameInfoData
        @GAME_TYPE = "GAME_TYPE"
        @GAME_MODE = "GAME_MODE"
        @PLAYER_TYPE = "PLAYER_TYPE"
        @HIGHEST_LEVEL = "HIGHEST_LEVEL"
        @CURRENT_LEVEL = "CURRENT_LEVEL"
        @SOFTWARE_INFORMATION = "SOFTWARE_INFORMATION"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_GameInfoData_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_GameInfoData
    end

    def self.instance()
        GameInfoData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_GameInfoData_instance) ? @@jfields_org_allbinary_game_GameInfoData_instance : nil
    end

    def self.instance=(value)
        GameInfoData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_GameInfoData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_GameInfoData_instance = GameInfoData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameInfoData.java_static_fields
            return GameInfoData.const_get(name, false) if GameInfoData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GameInfoData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

