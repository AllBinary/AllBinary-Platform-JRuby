# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class SensorActionFactory
    attr_accessor :ATTACK, :EVADE

    def jfields_org_allbinary_game_layer_SensorActionFactory
        @ATTACK = SensorAction.new("Attack")
        @EVADE = SensorAction.new("Evade")
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_SensorActionFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_layer_SensorActionFactory
    end

    def self.instance()
        SensorActionFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_SensorActionFactory_instance) ? @@jfields_org_allbinary_game_layer_SensorActionFactory_instance : nil
    end

    def self.instance=(value)
        SensorActionFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_SensorActionFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_SensorActionFactory_instance = SensorActionFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SensorActionFactory.java_static_fields
            return SensorActionFactory.const_get(name, false) if SensorActionFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :SensorAction, "org/allbinary/game/layer/SensorAction" unless const_defined?(:SensorAction, false)

begin
    SensorActionFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

