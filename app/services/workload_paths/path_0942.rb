# frozen_string_literal: true

module WorkloadPaths
  class Path0942
    INDEX = 942
    MODEL_OFFSETS = [141, 173, 83, 88, 0].freeze
    SALT = 74056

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
