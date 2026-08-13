# frozen_string_literal: true

module WorkloadPaths
  class Path4091
    INDEX = 4091
    MODEL_OFFSETS = [149, 198, 115, 90, 179].freeze
    SALT = 82385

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
