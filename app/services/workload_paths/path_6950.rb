# frozen_string_literal: true

module WorkloadPaths
  class Path6950
    INDEX = 6950
    MODEL_OFFSETS = [154, 93, 100, 158, 124, 149, 23, 8, 141].freeze
    SALT = 20806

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
