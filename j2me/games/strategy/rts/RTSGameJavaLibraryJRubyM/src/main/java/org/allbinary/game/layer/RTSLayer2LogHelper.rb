# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

class RTSLayer2LogHelper
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_RTSLayer2LogHelper_instance
    end
    

    def steeringUp(pathFindingLayerInterface)
    end
    

    def steeringFireOrStop(pathFindingLayerInterface)
    end
    

    def buildingAbove(pathFindingLayerInterface)
    end
    

    def buildingChaseLeft(pathFindingLayerInterface, angle)
    end
    

    def buildingChaseRight(pathFindingLayerInterface, angle)
    end
    

    def buildingDown(pathFindingLayerInterface)
    end
    

    def buildingChaseDown(pathFindingLayerInterface, angle)
    end
    

    def buildingChaseUp(pathFindingLayerInterface, angle)
    end
    

    def buildingLeft()
    end
    

    def buildingRight()
    end

    def self.instance()
        RTSLayer2LogHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_RTSLayer2LogHelper_instance) ? @@jfields_org_allbinary_game_layer_RTSLayer2LogHelper_instance : nil
    end

    def self.instance=(value)
        RTSLayer2LogHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_RTSLayer2LogHelper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_RTSLayer2LogHelper_instance = RTSLayer2LogHelper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            RTSLayer2LogHelper.java_static_fields
            return RTSLayer2LogHelper.const_get(name, false) if RTSLayer2LogHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PathFindingLayerInterface, "org/allbinary/game/layer/PathFindingLayerInterface" unless const_defined?(:PathFindingLayerInterface, false)

begin
    RTSLayer2LogHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

