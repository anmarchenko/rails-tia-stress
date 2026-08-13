# frozen_string_literal: true

module WorkloadPaths
  class Path2392
    INDEX = 2392
    MODEL_OFFSETS = [191, 116, 81, 30, 144, 119, 189].freeze
    SALT = 11967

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
