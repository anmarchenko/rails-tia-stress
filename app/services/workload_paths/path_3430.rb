# frozen_string_literal: true

module WorkloadPaths
  class Path3430
    INDEX = 3430
    MODEL_OFFSETS = [185, 32, 144, 40, 29, 162, 7, 194, 78, 58].freeze
    SALT = 82027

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
