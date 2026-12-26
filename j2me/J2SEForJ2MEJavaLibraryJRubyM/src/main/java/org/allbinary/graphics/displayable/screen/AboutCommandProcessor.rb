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
# package org.allbinary.graphics.displayable.screen

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Displayable; module Screen

class AboutCommandProcessor
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_displayable_screen_AboutCommandProcessor_instance
    end
    

    def process(midletCommandListener, command, canvas)
        midletCommandListener.commandAction(command, canvas)
    end

    def self.instance()
        AboutCommandProcessor.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_displayable_screen_AboutCommandProcessor_instance) ? @@jfields_org_allbinary_graphics_displayable_screen_AboutCommandProcessor_instance : nil
    end

    def self.instance=(value)
        AboutCommandProcessor.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_displayable_screen_AboutCommandProcessor_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_displayable_screen_AboutCommandProcessor_instance = AboutCommandProcessor.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AboutCommandProcessor.java_static_fields
            return AboutCommandProcessor.const_get(name, false) if AboutCommandProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Command, "javax/microedition/lcdui/Command" unless const_defined?(:Command, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end

begin
    AboutCommandProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

