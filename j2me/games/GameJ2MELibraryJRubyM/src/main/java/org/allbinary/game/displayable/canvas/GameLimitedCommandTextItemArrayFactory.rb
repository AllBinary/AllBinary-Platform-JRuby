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
# package org.allbinary.game.displayable.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

class GameLimitedCommandTextItemArrayFactory
    attr_accessor :commandTextItemArrayFactory

    def jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory
        @commandTextItemArrayFactory = ::Org::Allbinary::Graphics::Form::Item::CommandTextItemArrayFactory.new(::Org::Allbinary::Graphics::Form::Item::LimitCommandsVisitor.new())
    end

    def initialize
        jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory_instance
    end
    

    def getCommandTextItemArrayFactory()
        return @commandTextItemArrayFactory
    end

    def self.instance()
        GameLimitedCommandTextItemArrayFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory_instance) ? @@jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory_instance : nil
    end

    def self.instance=(value)
        GameLimitedCommandTextItemArrayFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_displayable_canvas_GameLimitedCommandTextItemArrayFactory_instance = GameLimitedCommandTextItemArrayFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameLimitedCommandTextItemArrayFactory.java_static_fields
            return GameLimitedCommandTextItemArrayFactory.const_get(name, false) if GameLimitedCommandTextItemArrayFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Form; module Item; autoload :CommandTextItemArrayFactory, "org/allbinary/graphics/form/item/CommandTextItemArrayFactory" unless const_defined?(:CommandTextItemArrayFactory, false); end; end; end; end; end
module ::Org; module Allbinary; module Graphics; module Form; module Item; autoload :LimitCommandsVisitor, "org/allbinary/graphics/form/item/LimitCommandsVisitor" unless const_defined?(:LimitCommandsVisitor, false); end; end; end; end; end

begin
    GameLimitedCommandTextItemArrayFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

