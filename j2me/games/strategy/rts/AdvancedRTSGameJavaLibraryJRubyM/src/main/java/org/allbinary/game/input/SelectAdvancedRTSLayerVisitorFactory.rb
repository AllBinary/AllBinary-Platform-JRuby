# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/SelectRTSLayerVisitorFactoryInterface"

module ::Org; module Allbinary; module Game; module Input

class SelectAdvancedRTSLayerVisitorFactory
    include SelectRTSLayerVisitorFactoryInterface
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_SelectAdvancedRTSLayerVisitorFactory_instance
    end
    

    def initialize()
    end
    

    def create(selectedRTSLayersPlayerGameInput)
        return SelectAdvancedRTSLayerVisitor.new(selectedRTSLayersPlayerGameInput)
    end
    java_overload :create, 1

    def self.instance()
        SelectAdvancedRTSLayerVisitorFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_SelectAdvancedRTSLayerVisitorFactory_instance) ? @@jfields_org_allbinary_game_input_SelectAdvancedRTSLayerVisitorFactory_instance : nil
    end

    def self.instance=(value)
        SelectAdvancedRTSLayerVisitorFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_SelectAdvancedRTSLayerVisitorFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_SelectAdvancedRTSLayerVisitorFactory_instance = SelectAdvancedRTSLayerVisitorFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SelectAdvancedRTSLayerVisitorFactory.java_static_fields
            return SelectAdvancedRTSLayerVisitorFactory.const_get(name, false) if SelectAdvancedRTSLayerVisitorFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Visitor; autoload :Visitor, "org/allbinary/logic/util/visitor/Visitor" unless const_defined?(:Visitor, false); end; end; end; end; end
autoload :SelectAdvancedRTSLayerVisitor, "org/allbinary/game/input/SelectAdvancedRTSLayerVisitor" unless const_defined?(:SelectAdvancedRTSLayerVisitor, false)
autoload :SelectedRTSLayersPlayerGameInput, "org/allbinary/game/input/SelectedRTSLayersPlayerGameInput" unless const_defined?(:SelectedRTSLayersPlayerGameInput, false)

begin
    SelectAdvancedRTSLayerVisitorFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

