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
# package org.allbinary.game.ag.layer.pickup.life

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Ag; module Layer; module Pickup; module Life

class LifeResources
    attr_accessor :RESOURCE

    def jfields_org_allbinary_game_ag_layer_pickup_life_LifeResources
        @RESOURCE = "life_drop_20_by_20.png"
    end
    

    def initialize()
        jfields_org_allbinary_game_ag_layer_pickup_life_LifeResources
    end
    

    def self.getInstance()
        return SINGLETON
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, LifeResources.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            LifeResources.java_static_fields
            return LifeResources.const_get(name, false) if LifeResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LifeResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

