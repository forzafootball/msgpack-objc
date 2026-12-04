# coding: utf-8
Pod::Spec.new do |spec|
  spec.name                      = 'MessagePack'
  spec.version                   = '1.2.0'
  spec.ios.deployment_target     = '16.0'
  spec.watchos.deployment_target = '9.0'
  spec.frameworks                = 'Foundation'
  spec.license                   = { type: "Internal", text: "Only for internal use." }
  spec.authors                   = {'Joel Ekström' => 'joel@forzafootball.com'}
  spec.summary                   = 'An Objective-C wrapper for msgpack-c'
  spec.homepage                  = 'https://github.com/forzafootball/msgpack-objc'
  spec.source                    = { :git => 'https://github.com/forzafootball/msgpack-objc.git', :tag => "v#{ spec.version }" }
  spec.source_files              = 'msgpack-objc/**/*.{h,m}'
  spec.dependency                  'msgpack-c', '~> 3.3'
end
