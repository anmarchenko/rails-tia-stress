# frozen_string_literal: true

module WorkloadPaths
  class Path4424
    INDEX = 4424
    MODEL_OFFSETS = [1, 27, 26, 146, 82, 23, 54, 17, 30].freeze
    SALT = 51622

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
