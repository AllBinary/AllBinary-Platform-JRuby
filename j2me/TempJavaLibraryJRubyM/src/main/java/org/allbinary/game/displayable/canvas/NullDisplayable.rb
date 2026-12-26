# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.displayable.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/lcdui/Canvas"

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

#Temp should not be in any build
class NullDisplayable < ::Javax::Microedition::Lcdui::Canvas
    

    def self.getInstance()
        return SINGLETON
    end
    

    def initialize()
        super()
    end
    

    def paint(graphics)
    end
    java_overload :paint, 1, -> { [::Javax::Microedition::Lcdui::Graphics] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, NullDisplayable.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            NullDisplayable.java_static_fields
            return NullDisplayable.const_get(name, false) if NullDisplayable.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end

begin
    NullDisplayable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

