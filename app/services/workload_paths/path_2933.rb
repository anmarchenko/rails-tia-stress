# frozen_string_literal: true

module WorkloadPaths
  class Path2933
    INDEX = 2933
    MODEL_OFFSETS = [136, 8, 22, 132, 149].freeze
    SALT = 75439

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
