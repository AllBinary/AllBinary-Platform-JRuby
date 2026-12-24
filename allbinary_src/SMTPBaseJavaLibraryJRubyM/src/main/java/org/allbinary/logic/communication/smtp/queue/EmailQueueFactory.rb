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
# package org.allbinary.logic.communication.smtp.queue

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Smtp; module QueuePackage

class EmailQueueFactory
    

    def initialize()
    end
    

    def self.getInstance()
        return @@emailQueueInterface
    end

    def self.emailQueueInterface()
        EmailQueueFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@emailQueueInterface) ? @@emailQueueInterface : nil
    end

    def self.emailQueueInterface=(value)
        EmailQueueFactory.java_static_fields unless @java_static_fields_started
        @@emailQueueInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@emailQueueInterface = BasicEmailQueue.getInstance()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            EmailQueueFactory.java_static_fields
            return EmailQueueFactory.const_get(name, false) if EmailQueueFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BasicEmailQueue, "org/allbinary/logic/communication/smtp/queue/BasicEmailQueue" unless const_defined?(:BasicEmailQueue, false)
autoload :EmailQueueInterface, "org/allbinary/logic/communication/smtp/queue/EmailQueueInterface" unless const_defined?(:EmailQueueInterface, false)

begin
    EmailQueueFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

