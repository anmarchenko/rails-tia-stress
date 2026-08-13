# frozen_string_literal: true

module WorkloadPaths
  class Path0953
    INDEX = 953
    MODEL_OFFSETS = [152, 135, 98].freeze
    SALT = 19388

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
