# frozen_string_literal: true

RSpec.describe Avm::Scms::Null::Commit do
  let(:source_path) { temp_dir }
  let(:scm) { Avm::Scms::Null.new(source_path) }
  let(:instance) { scm.head_commit }

  describe '#deploy_to_env_path' do
    let(:target_path) { temp_dir.join('target') }

    before do
      source_path.join('a_file').write('a content')
      instance.deploy_to_env_path(EacRubyUtils::Envs.local, target_path).run
    end

    it { expect(target_path.join('a_file').read).to eq('a content') }
  end
end
