# frozen_string_literal: true

module WorkloadPaths
  class Path2701
    INDEX = 2701
    MODEL_OFFSETS = [152, 66, 100, 47, 12, 61].freeze
    SALT = 17849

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
