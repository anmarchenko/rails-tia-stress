# frozen_string_literal: true

module WorkloadPaths
  class Path4379
    INDEX = 4379
    MODEL_OFFSETS = [89, 24, 23, 18, 35, 20, 10, 178, 162, 173, 64].freeze
    SALT = 46445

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
