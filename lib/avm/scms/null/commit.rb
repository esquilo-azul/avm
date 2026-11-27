# frozen_string_literal: true

module Avm
  module Scms
    class Null < ::Avm::Scms::Base
      class Commit < ::Avm::Scms::Commit
        common_constructor :scm

        # @return [Array<Pathname>]
        def changed_files
          []
        end

        # @param target_env [EacRubyUtils::Envs::BaseEnv]
        # @param target_path [Pathname]
        # @return [Avm::Files::Deploy]
        def deploy_to_env_path(target_env, target_path)
          ::Avm::Files::Deploy.new(target_env, target_path).append_plain_directory(scm.path)
        end

        # @return [Boolean]
        def fixup?
          false
        end

        # @return [nil]
        def id
          nil
        end

        # @param _other [Avm::Scms::Null::Commit]
        # @return [Avm::Scms::Null::Commit]
        def merge_with(_other)
          self
        end

        # @param _new_message [String]
        # @return [Avm::Scms::Null::Commit]
        def reword(_new_message)
          self
        end

        # @param _path [Pathname]
        # @return [Boolean]
        def scm_file?(_path)
          false
        end

        # @return [nil]
        def subject
          nil
        end

        # @return [String]
        def to_s
          "Null [#{scm.path}]"
        end
      end
    end
  end
end
