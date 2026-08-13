# frozen_string_literal: true

module WorkloadPaths
  class Path3406
    INDEX = 3406
    MODEL_OFFSETS = [55, 95, 119, 74, 5, 80].freeze
    SALT = 71688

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
