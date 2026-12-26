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
# package org.allbinary.logic.communication.smtp.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/util/EventListener"

module ::Org; module Allbinary; module Logic; module Communication; module Smtp; module Event

module UserEmailEventListenerInterface
    include ::JavaRuntime::Util::EventListener
    

    # throws Exception
    def onEmailSendRequest(userEmailInfoEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :onEmailSendRequest, 1, -> { [EmailEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(EmailEvent)) end
end

autoload :EmailEvent, "org/allbinary/logic/communication/smtp/event/EmailEvent" unless const_defined?(:EmailEvent, false)

end; end; end; end; end; end

