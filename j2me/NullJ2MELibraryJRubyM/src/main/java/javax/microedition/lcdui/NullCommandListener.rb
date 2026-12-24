# Generated Code Do Not Modify
# frozen_string_literal: false
# package javax.microedition.lcdui

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/lcdui/CommandListener"

module ::Javax; module Microedition; module Lcdui

class NullCommandListener
    include CommandListener
    

    def commandAction(c, d)
    end
    java_overload :commandAction, 2

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_COMMAND_LISTENER, NullCommandListener.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_COMMAND_LISTENER].include?(name)
            NullCommandListener.java_static_fields
            return NullCommandListener.const_get(name, false) if NullCommandListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :Command, "javax/microedition/lcdui/Command" unless const_defined?(:Command, false)
autoload :Displayable, "javax/microedition/lcdui/Displayable" unless const_defined?(:Displayable, false)

begin
    NullCommandListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

