# frozen_string_literal: true

module WorkloadPaths
  class Path0579
    INDEX = 579
    MODEL_OFFSETS = [137, 178, 109, 18, 140, 13, 122].freeze
    SALT = 28554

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
