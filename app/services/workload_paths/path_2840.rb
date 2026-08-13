# frozen_string_literal: true

module WorkloadPaths
  class Path2840
    INDEX = 2840
    MODEL_OFFSETS = [75, 179, 39, 22, 94, 98, 34, 131, 199, 159, 27].freeze
    SALT = 10100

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
