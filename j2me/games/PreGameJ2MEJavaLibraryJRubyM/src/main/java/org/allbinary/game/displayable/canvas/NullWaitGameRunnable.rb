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
require "org/allbinary/game/displayable/canvas/GameRunnable"

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

class NullWaitGameRunnable < GameRunnable
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_displayable_canvas_NullWaitGameRunnable_instance
    end

    def self.instance()
        NullWaitGameRunnable.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_displayable_canvas_NullWaitGameRunnable_instance) ? @@jfields_org_allbinary_game_displayable_canvas_NullWaitGameRunnable_instance : nil
    end

    def self.instance=(value)
        NullWaitGameRunnable.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_displayable_canvas_NullWaitGameRunnable_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_displayable_canvas_NullWaitGameRunnable_instance = NullWaitGameRunnable.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullWaitGameRunnable.java_static_fields
            return NullWaitGameRunnable.const_get(name, false) if NullWaitGameRunnable.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullWaitGameRunnable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

