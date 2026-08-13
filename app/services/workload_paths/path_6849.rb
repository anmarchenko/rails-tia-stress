# frozen_string_literal: true

module WorkloadPaths
  class Path6849
    INDEX = 6849
    MODEL_OFFSETS = [188, 18, 161, 28, 41, 66, 57, 8, 125, 132, 48, 184].freeze
    SALT = 37540

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
