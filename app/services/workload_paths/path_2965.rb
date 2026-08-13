# frozen_string_literal: true

module WorkloadPaths
  class Path2965
    INDEX = 2965
    MODEL_OFFSETS = [173, 53, 142, 18, 16, 58, 164, 57, 79, 101, 61].freeze
    SALT = 80586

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
