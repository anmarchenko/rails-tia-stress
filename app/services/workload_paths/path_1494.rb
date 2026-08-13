# frozen_string_literal: true

module WorkloadPaths
  class Path1494
    INDEX = 1494
    MODEL_OFFSETS = [191, 2, 62, 51, 91, 72, 150, 93, 182, 124, 66, 47].freeze
    SALT = 72120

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
