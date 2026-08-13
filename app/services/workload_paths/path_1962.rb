# frozen_string_literal: true

module WorkloadPaths
  class Path1962
    INDEX = 1962
    MODEL_OFFSETS = [156, 114, 177, 142, 41, 161].freeze
    SALT = 92380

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
