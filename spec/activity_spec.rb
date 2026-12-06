# frozen_string_literal: true

require_relative 'spec_helper'
require_relative '../_lib/post'

RSpec.describe Strava::Models::DetailedActivity do
  subject(:activity) { described_class.new('workout_type' => workout_type) }

  { 1 => 'race', 2 => 'long run', 3 => 'workout', 'race' => 'race', 'long run' => 'long run', 'workout' => 'workout' }.each do |value, name|
    context "with workout type #{value.inspect}" do
      let(:workout_type) { value }

      it "is a #{name}" do
        expect(activity.workout_type).to eq name
      end
    end
  end

  context 'with a default workout type' do
    let(:workout_type) { 0 }

    it 'has no workout type' do
      expect(activity.workout_type).to be_nil
    end
  end

  context 'with a cached race' do
    subject(:activity) { described_class.new(JSON.parse(File.read(path))) }

    let(:path) { File.expand_path('../_activities/2022/2022-11-06-run-26.55mi-4h43m22s.json', __dir__) }

    it 'is a race' do
      expect(activity).to be_race
    end
  end
end
