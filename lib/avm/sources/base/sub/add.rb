# frozen_string_literal: true

module Avm
  module Sources
    class Base
      class Sub
        class Add
          acts_as_instance_method
          enable_memoized

          # !method initialize(sub, application, branch = nil)
          # @param sub [Avm::Sources::Base::Sub]
          # @param application [Avm::Applications::Base]
          # @param branch [String, nil]
          common_constructor :sub, :application, :branch, default: [nil]
          delegate :source, to: :sub

          # @return [void]
          def result
            source.scm.commit_if_change(-> { commit_message }) { do_changes }
          end

          protected

          # @return [Avm::VersionNumber, nil]
          memoize def added_version
            ::Avm::Registry.sources.detect_optional(sub.absolute_path, parent: source)
              .if_present(&:version)
          end

          # @return [String]
          def commit_message
            if added_version.present?
              i18n_commit_message(:add_version_commit_message, version: added_version)
            else
              i18n_commit_message(:add_commit_message)
            end
          end

          # @return [void]
          def do_changes
            source.scm.sub_add(sub.sub_path, application, branch)
            source.on_sub_updated
          end

          # @param key [Symbol]
          # @param values [Hash]
          # @return [String]
          def i18n_commit_message(key, values = {})
            sub.i18n_translate(key, values.merge(sub_path: sub.sub_path, __locale: source.locale))
          end
        end
      end
    end
  end
end
