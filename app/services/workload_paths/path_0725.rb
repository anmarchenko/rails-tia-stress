# frozen_string_literal: true

module WorkloadPaths
  class Path0725
    INDEX = 725
    MODEL_OFFSETS = [13, 124, 194, 190, 129, 117, 55, 34].freeze
    SALT = 68769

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
