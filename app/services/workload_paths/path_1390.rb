# frozen_string_literal: true

module WorkloadPaths
  class Path1390
    INDEX = 1390
    MODEL_OFFSETS = [113, 189, 102, 18, 49, 153, 66, 76, 42].freeze
    SALT = 76916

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
