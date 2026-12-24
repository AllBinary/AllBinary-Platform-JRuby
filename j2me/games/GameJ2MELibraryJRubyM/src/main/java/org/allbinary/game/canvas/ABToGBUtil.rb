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
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

class ABToGBUtil
    attr_accessor :abCanvas, :allBinaryGameLayerManager

    def jfields_org_allbinary_game_canvas_ABToGBUtil
        @abCanvas = ::Javax::Microedition::Lcdui::NullCanvas::NULL_CANVAS
        @allBinaryGameLayerManager = ::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager.getNullInstance()
    end

    def initialize
        jfields_org_allbinary_game_canvas_ABToGBUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_canvas_ABToGBUtil_instance
    end

    def self.instance()
        ABToGBUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_canvas_ABToGBUtil_instance) ? @@jfields_org_allbinary_game_canvas_ABToGBUtil_instance : nil
    end

    def self.instance=(value)
        ABToGBUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_canvas_ABToGBUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_canvas_ABToGBUtil_instance = ABToGBUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ABToGBUtil.java_static_fields
            return ABToGBUtil.const_get(name, false) if ABToGBUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :NullCanvas, "javax/microedition/lcdui/NullCanvas" unless const_defined?(:NullCanvas, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end

begin
    ABToGBUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

