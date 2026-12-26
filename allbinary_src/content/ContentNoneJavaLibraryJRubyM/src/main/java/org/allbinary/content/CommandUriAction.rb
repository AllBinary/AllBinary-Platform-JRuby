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
# package org.allbinary.content

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Content

class CommandUriAction
    attr_accessor :logUtil

    def jfields_org_allbinary_content_CommandUriAction
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_content_CommandUriAction
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_content_CommandUriAction_instance
    end
    

    def add(command, url)
    end
    

    def process(command)
    end

    def self.instance()
        CommandUriAction.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_content_CommandUriAction_instance) ? @@jfields_org_allbinary_content_CommandUriAction_instance : nil
    end

    def self.instance=(value)
        CommandUriAction.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_content_CommandUriAction_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_content_CommandUriAction_instance = CommandUriAction.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CommandUriAction.java_static_fields
            return CommandUriAction.const_get(name, false) if CommandUriAction.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Command, "javax/microedition/lcdui/Command" unless const_defined?(:Command, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end

begin
    CommandUriAction.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

