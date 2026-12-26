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
# package org.allbinary.game.displayable.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/displayable/canvas/BaseMenuBehavior"

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

class InGameMenuBehavior < BaseMenuBehavior
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_displayable_canvas_InGameMenuBehavior_instanceC
    end
    

    # throws Exception
    def onDisplayChangeEvent(allBinaryGameCanvas, displayChangeEvent)
        allBinaryGameCanvas.updateMenuFromEvent(displayChangeEvent)
    end
    java_overload :onDisplayChangeEvent, 2, -> { [AllBinaryGameCanvas, ::Org::Allbinary::Graphics::Displayable::Event::DisplayChangeEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Graphics::Displayable::Event::DisplayChangeEvent)) end
    

    def initSpecialPaint(allBinaryGameCanvas)
        allBinaryGameCanvas.setNonBotPaintableP(GameCanvasNonBotPaintable.new(allBinaryGameCanvas))
    end
    java_overload :initSpecialPaint, 1, -> { [AllBinaryGameCanvas] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) end
    

    # throws Exception
    def initMenu(allBinaryGameCanvas)
        allBinaryGameCanvas.initMenu2()
    end
    java_overload :initMenu, 1, -> { [AllBinaryGameCanvas] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) end
    

    # throws Exception
    def updateMenu(allBinaryGameCanvas)
        allBinaryGameCanvas.initMenu2()
    end
    java_overload :updateMenu, 1, -> { [AllBinaryGameCanvas] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) end
    

    # throws Exception
    def popupMenu(allBinaryGameCanvas)
        allBinaryGameCanvas.popupMenu2()
    end
    java_overload :popupMenu, 1, -> { [AllBinaryGameCanvas] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) end
    

    def closeMenu(allBinaryGameCanvas)
        allBinaryGameCanvas.closeMenu2()
    end
    java_overload :closeMenu, 1, -> { [AllBinaryGameCanvas] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryGameCanvas)) end

    def self.instanceC()
        InGameMenuBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_displayable_canvas_InGameMenuBehavior_instanceC) ? @@jfields_org_allbinary_game_displayable_canvas_InGameMenuBehavior_instanceC : nil
    end

    def self.instanceC=(value)
        InGameMenuBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_displayable_canvas_InGameMenuBehavior_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_displayable_canvas_InGameMenuBehavior_instanceC = InGameMenuBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InGameMenuBehavior.java_static_fields
            return InGameMenuBehavior.const_get(name, false) if InGameMenuBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEvent, "org/allbinary/graphics/displayable/event/DisplayChangeEvent" unless const_defined?(:DisplayChangeEvent, false); end; end; end; end; end
autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false)
autoload :GameCanvasNonBotPaintable, "org/allbinary/game/displayable/canvas/GameCanvasNonBotPaintable" unless const_defined?(:GameCanvasNonBotPaintable, false)

begin
    InGameMenuBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

