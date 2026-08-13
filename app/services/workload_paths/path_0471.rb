# frozen_string_literal: true

module WorkloadPaths
  class Path0471
    INDEX = 471
    MODEL_OFFSETS = [141, 165, 170, 46, 105, 190, 155, 70, 39, 178].freeze
    SALT = 36281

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
