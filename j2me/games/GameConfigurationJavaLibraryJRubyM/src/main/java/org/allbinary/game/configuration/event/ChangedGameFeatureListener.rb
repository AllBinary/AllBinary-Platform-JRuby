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
# package org.allbinary.game.configuration.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/configuration/event/BaseChangedGameFeatureListener"

module ::Org; module Allbinary; module Game; module Configuration; module Event

class ChangedGameFeatureListener < BaseChangedGameFeatureListener
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_event_ChangedGameFeatureListener_gameFeatureListener
    end
    

    def isChangedGameConfiguration(gameConfiguration)
        return @list.contains(gameConfiguration)
    end
    java_overload :isChangedGameConfiguration, 1, -> { [::Org::Allbinary::Game::Configuration::GameConfiguration] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Configuration::GameConfiguration)) end

    def self.gameFeatureListener()
        ChangedGameFeatureListener.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_event_ChangedGameFeatureListener_gameFeatureListener) ? @@jfields_org_allbinary_game_configuration_event_ChangedGameFeatureListener_gameFeatureListener : nil
    end

    def self.gameFeatureListener=(value)
        ChangedGameFeatureListener.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_event_ChangedGameFeatureListener_gameFeatureListener = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_event_ChangedGameFeatureListener_gameFeatureListener = ChangedGameFeatureListener.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ChangedGameFeatureListener.java_static_fields
            return ChangedGameFeatureListener.const_get(name, false) if ChangedGameFeatureListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Configuration; autoload :GameConfiguration, "org/allbinary/game/configuration/GameConfiguration" unless const_defined?(:GameConfiguration, false); end; end; end; end

begin
    ChangedGameFeatureListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

