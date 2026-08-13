# frozen_string_literal: true

module WorkloadPaths
  class Path2609
    INDEX = 2609
    MODEL_OFFSETS = [191, 54, 155, 8, 51, 40, 162, 170, 144].freeze
    SALT = 37325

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
