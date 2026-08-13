# frozen_string_literal: true

module WorkloadPaths
  class Path5413
    INDEX = 5413
    MODEL_OFFSETS = [12, 194, 190, 112, 89, 144].freeze
    SALT = 18672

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
