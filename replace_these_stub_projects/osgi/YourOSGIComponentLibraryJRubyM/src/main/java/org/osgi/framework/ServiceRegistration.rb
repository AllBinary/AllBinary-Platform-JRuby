# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.osgi.framework

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Osgi; module Framework

module ServiceRegistration
    

    def getReference()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :ServiceReference, "org/osgi/framework/ServiceReference" unless const_defined?(:ServiceReference, false)

end; end; end

