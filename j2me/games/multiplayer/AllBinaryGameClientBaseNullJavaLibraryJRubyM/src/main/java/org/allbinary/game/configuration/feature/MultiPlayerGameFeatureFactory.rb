# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.configuration.feature

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration; module Feature

class MultiPlayerGameFeatureFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory_instance
    end
    

    def initialize()
    end
    

    def addCommands(anyType)
        gameCommandsFactory = ::Org::Allbinary::Game::Commands::GameCommandsFactory.getInstance()
        canvas = anyType
        canvas.addCommand(gameCommandsFactory.QUIT_COMMAND)
    end

    def self.instance()
        MultiPlayerGameFeatureFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory_instance) ? @@jfields_org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory_instance : nil
    end

    def self.instance=(value)
        MultiPlayerGameFeatureFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_feature_MultiPlayerGameFeatureFactory_instance = MultiPlayerGameFeatureFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MultiPlayerGameFeatureFactory.java_static_fields
            return MultiPlayerGameFeatureFactory.const_get(name, false) if MultiPlayerGameFeatureFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Org; module Allbinary; module Game; module Commands; autoload :GameCommandsFactory, "org/allbinary/game/commands/GameCommandsFactory" unless const_defined?(:GameCommandsFactory, false); end; end; end; end

begin
    MultiPlayerGameFeatureFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

