# frozen_string_literal: true

module WorkloadPaths
  class Path2537
    INDEX = 2537
    MODEL_OFFSETS = [14, 40, 62, 147, 198, 130, 136].freeze
    SALT = 89110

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
