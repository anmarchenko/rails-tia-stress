# frozen_string_literal: true

module WorkloadPaths
  class Path2622
    INDEX = 2622
    MODEL_OFFSETS = [185, 82, 144, 169, 58, 26, 3, 21, 109, 132].freeze
    SALT = 88261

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
