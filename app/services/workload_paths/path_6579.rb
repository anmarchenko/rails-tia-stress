# frozen_string_literal: true

module WorkloadPaths
  class Path6579
    INDEX = 6579
    MODEL_OFFSETS = [183, 124, 86, 6, 191, 28, 47, 31, 178, 29].freeze
    SALT = 28504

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
