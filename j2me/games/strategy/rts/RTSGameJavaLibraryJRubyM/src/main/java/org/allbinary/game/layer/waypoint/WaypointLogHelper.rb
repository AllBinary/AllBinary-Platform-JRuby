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
# package org.allbinary.game.layer.waypoint

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Waypoint

class WaypointLogHelper
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_waypoint_WaypointLogHelper_instance
    end
    

    def onWaypointEvent(associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    end
    

    def addWaypointFromBuilding(associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    end
    

    def addWaypointFromBuildingList(associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list)
    end
    

    def insertWaypoint(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName)
    end
    

    def insertWaypointList(associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list)
    end
    

    def setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer, pathsList)
    end
    

    def moveAwayFromBuilding(associatedAdvancedRTSGameLayer)
    end
    

    def needToMove(associatedAdvancedRTSGameLayer, unitWaypointBehavior)
    end
    

    def setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer)
    end
    

    def setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
    end
    

    def setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)
    end

    def self.instance()
        WaypointLogHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_waypoint_WaypointLogHelper_instance) ? @@jfields_org_allbinary_game_layer_waypoint_WaypointLogHelper_instance : nil
    end

    def self.instance=(value)
        WaypointLogHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_waypoint_WaypointLogHelper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_waypoint_WaypointLogHelper_instance = WaypointLogHelper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            WaypointLogHelper.java_static_fields
            return WaypointLogHelper.const_get(name, false) if WaypointLogHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :PathFindingLayerInterface, "org/allbinary/game/layer/PathFindingLayerInterface" unless const_defined?(:PathFindingLayerInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :WaypointBehaviorBase, "org/allbinary/game/layer/WaypointBehaviorBase" unless const_defined?(:WaypointBehaviorBase, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

begin
    WaypointLogHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

