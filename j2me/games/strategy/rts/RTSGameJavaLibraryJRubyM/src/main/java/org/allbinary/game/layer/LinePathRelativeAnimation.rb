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
require "org/allbinary/game/layer/LinePathAnimation"

module ::Org; module Allbinary; module Game; module Layer

class LinePathRelativeAnimation < LinePathAnimation
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_LinePathRelativeAnimation_instanceC
    end
    

    def paint(graphics, point, nextPoint, tiledLayer)
        graphics.drawLine(nextPoint.getX() - tiledLayer.getXP(), nextPoint.getY() - tiledLayer.getYP(), point.getX() - tiledLayer.getXP(), point.getY() - tiledLayer.getYP())
    end
    java_overload :paint, 4, -> { [::Javax::Microedition::Lcdui::Graphics, ::Org::Allbinary::Graphics::GPoint, ::Org::Allbinary::Graphics::GPoint, ::Org::Allbinary::Layer::Layer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Graphics::GPoint)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Graphics::GPoint)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::Layer)) end

    def self.instanceC()
        LinePathRelativeAnimation.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_LinePathRelativeAnimation_instanceC) ? @@jfields_org_allbinary_game_layer_LinePathRelativeAnimation_instanceC : nil
    end

    def self.instanceC=(value)
        LinePathRelativeAnimation.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_LinePathRelativeAnimation_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_LinePathRelativeAnimation_instanceC = LinePathRelativeAnimation.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LinePathRelativeAnimation.java_static_fields
            return LinePathRelativeAnimation.const_get(name, false) if LinePathRelativeAnimation.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :Layer, "org/allbinary/layer/Layer" unless const_defined?(:Layer, false); end; end; end

begin
    LinePathRelativeAnimation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

