# frozen_string_literal: true

module WorkloadPaths
  class Path6681
    INDEX = 6681
    MODEL_OFFSETS = [74, 48, 31, 191, 24, 52, 80, 146, 117, 51, 89].freeze
    SALT = 42273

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
