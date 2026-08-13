# frozen_string_literal: true

module WorkloadPaths
  class Path4342
    INDEX = 4342
    MODEL_OFFSETS = [171, 118, 93, 21, 150, 110, 19, 141].freeze
    SALT = 31999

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
