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

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

class BaseMenuBehavior
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_displayable_canvas_BaseMenuBehavior_instance
    end
    

    # throws Exception
    def onDisplayChangeEvent(allBinaryGameCanvas, displayChangeEvent)
    end
    

    def initSpecialPaint(allBinaryGameCanvas)
        allBinaryGameCanvas.setNonBotPaintableP(::Org::Allbinary::Graphics::Paint::NullPaintable.getInstance())
    end
    

    # throws Exception
    def initMenu(allBinaryGameCanvas)
    end
    

    # throws Exception
    def updateMenu(allBinaryGameCanvas)
    end
    

    # throws Exception
    def popupMenu(allBinaryGameCanvas)
    end
    

    def closeMenu(allBinaryGameCanvas)
    end

    def self.instance()
        BaseMenuBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_displayable_canvas_BaseMenuBehavior_instance) ? @@jfields_org_allbinary_game_displayable_canvas_BaseMenuBehavior_instance : nil
    end

    def self.instance=(value)
        BaseMenuBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_displayable_canvas_BaseMenuBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_displayable_canvas_BaseMenuBehavior_instance = BaseMenuBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BaseMenuBehavior.java_static_fields
            return BaseMenuBehavior.const_get(name, false) if BaseMenuBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Displayable; module Event; autoload :DisplayChangeEvent, "org/allbinary/graphics/displayable/event/DisplayChangeEvent" unless const_defined?(:DisplayChangeEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullPaintable, "org/allbinary/graphics/paint/NullPaintable" unless const_defined?(:NullPaintable, false); end; end; end; end
autoload :AllBinaryGameCanvas, "org/allbinary/game/displayable/canvas/AllBinaryGameCanvas" unless const_defined?(:AllBinaryGameCanvas, false)

begin
    BaseMenuBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

