# frozen_string_literal: true

module WorkloadPaths
  class Path4270
    INDEX = 4270
    MODEL_OFFSETS = [121, 69, 7, 122, 131, 166].freeze
    SALT = 43459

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
