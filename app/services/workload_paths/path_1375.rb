# frozen_string_literal: true

module WorkloadPaths
  class Path1375
    INDEX = 1375
    MODEL_OFFSETS = [174, 16, 156, 43].freeze
    SALT = 86294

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
