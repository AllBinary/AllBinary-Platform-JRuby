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
# package org.allbinary.game.graphics.hud

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Graphics; module Hud

class BasicHudFactory
    attr_accessor :DIRECTION_EXCEPTION, :VERTICAL, :HORIZONTAL, :BOTTOMLEFT, :BOTTOMRIGHT, :TOPLEFT, :TOPRIGHT, :BOTTOMCENTER, :TOPCENTER, :ABSOLUTE

    def jfields_org_allbinary_game_graphics_hud_BasicHudFactory
        @DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently"
        @VERTICAL = 0
        @HORIZONTAL = 1
        @BOTTOMLEFT = 0
        @BOTTOMRIGHT = 1
        @TOPLEFT = 2
        @TOPRIGHT = 3
        @BOTTOMCENTER = 4
        @TOPCENTER = 5
        @ABSOLUTE = 6
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_graphics_hud_BasicHudFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_graphics_hud_BasicHudFactory
    end

    def self.instance()
        BasicHudFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_graphics_hud_BasicHudFactory_instance) ? @@jfields_org_allbinary_game_graphics_hud_BasicHudFactory_instance : nil
    end

    def self.instance=(value)
        BasicHudFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_graphics_hud_BasicHudFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_graphics_hud_BasicHudFactory_instance = BasicHudFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicHudFactory.java_static_fields
            return BasicHudFactory.const_get(name, false) if BasicHudFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    BasicHudFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

