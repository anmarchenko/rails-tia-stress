# frozen_string_literal: true

module WorkloadPaths
  class Path2249
    INDEX = 2249
    MODEL_OFFSETS = [83, 128, 18, 161, 16, 143, 186, 144, 48].freeze
    SALT = 74980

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
