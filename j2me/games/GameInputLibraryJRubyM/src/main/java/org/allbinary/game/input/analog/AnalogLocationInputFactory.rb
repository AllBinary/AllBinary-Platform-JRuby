# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.input.analog

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Input; module Analog

class AnalogLocationInputFactory
    attr_accessor :list

    def jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory
    end
    

    def addPlayer(playerInputId)
        analogLocationInput = AnalogLocationInput::NULL_ANALOG_LOCATION_INPUT
        if playerInputId < @list.size()
            analogLocationInput = @list.get(playerInputId)
        end
        if analogLocationInput == AnalogLocationInput::NULL_ANALOG_LOCATION_INPUT
            analogLocationInput = AnalogLocationInput.new(playerInputId)
            @list.add(analogLocationInput)
        end
    end
    

    def getInstanceForPlayer(playerInputId)
        return @list.get(playerInputId)
    end
    

    def getList()
        return @list
    end

    def self.instance()
        AnalogLocationInputFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory_instance) ? @@jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory_instance : nil
    end

    def self.instance=(value)
        AnalogLocationInputFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_analog_AnalogLocationInputFactory_instance = AnalogLocationInputFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AnalogLocationInputFactory.java_static_fields
            return AnalogLocationInputFactory.const_get(name, false) if AnalogLocationInputFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :AnalogLocationInput, "org/allbinary/game/input/analog/AnalogLocationInput" unless const_defined?(:AnalogLocationInput, false)

begin
    AnalogLocationInputFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

