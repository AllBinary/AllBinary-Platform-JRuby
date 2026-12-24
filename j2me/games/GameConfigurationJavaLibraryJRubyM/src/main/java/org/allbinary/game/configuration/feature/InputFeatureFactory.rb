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
# package org.allbinary.game.configuration.feature

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration; module Feature

class InputFeatureFactory
    attr_accessor :REMOVE_DUPLICATE_KEY_PRESSES, :INPUT_MAPPING, :MULTI_KEY_PRESS, :SINGLE_KEY_REPEAT_PRESS, :SINGLE_KEY_PRESS

    def jfields_org_allbinary_game_configuration_feature_InputFeatureFactory
        @REMOVE_DUPLICATE_KEY_PRESSES = InputFeature.new("Remove Duplicate Key Presses")
        @INPUT_MAPPING = InputFeature.new("Input Mapping")
        @MULTI_KEY_PRESS = InputFeature.new("Multi Key Press")
        @SINGLE_KEY_REPEAT_PRESS = InputFeature.new("Single Key Repeat Press")
        @SINGLE_KEY_PRESS = InputFeature.new("Single Key Press")
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_feature_InputFeatureFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_configuration_feature_InputFeatureFactory
    end
    

    def isSingleKeyProcessing()
        features = Features.getInstance()
        if features.isFeature(@SINGLE_KEY_REPEAT_PRESS) || features.isFeature(@SINGLE_KEY_PRESS)
            return true
        else
            return false
        end
    end

    def self.instance()
        InputFeatureFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_feature_InputFeatureFactory_instance) ? @@jfields_org_allbinary_game_configuration_feature_InputFeatureFactory_instance : nil
    end

    def self.instance=(value)
        InputFeatureFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_feature_InputFeatureFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_feature_InputFeatureFactory_instance = InputFeatureFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InputFeatureFactory.java_static_fields
            return InputFeatureFactory.const_get(name, false) if InputFeatureFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false)
autoload :InputFeature, "org/allbinary/game/configuration/feature/InputFeature" unless const_defined?(:InputFeature, false)

begin
    InputFeatureFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

